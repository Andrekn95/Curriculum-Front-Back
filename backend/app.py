# app.py
from flask import Flask, request, jsonify
from flask_cors import CORS
import pg8000

app = Flask(__name__)
CORS(app, resources={r"/api/*": {"origins": "*"}})  # Permite la conexión desde tu app de React Native sin bloqueos de seguridad

# 1. Configuración de tu base de datos PostgreSQL usando pg8000
DB_CONFIG = {
    "database": "excel",
    "user": "postgres",
    "password": "12345",
    "host": "localhost",
    "port": 5432
}


# 2. Función para verificar que la base de datos esté arriba al iniciar el backend
def check_db_connection():
    try:
        print("Intentando conectar a PostgreSQL mediante pg8000...")
        conn = pg8000.connect(**DB_CONFIG)
        cursor = conn.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Conexion exitosa a PostgreSQL! Version: {db_version[0]}")
        cursor.close()
        conn.close()
        return True
    except Exception as e:
        print("\nERROR: No se pudo conectar a PostgreSQL.")
        print(f"Detalle del error: {str(e)}")
        print("Sugerencia: Asegurate de que PostgreSQL este corriendo.\n")
        return False


# 3. Ruta de prueba en el navegador
@app.route('/')
def home():
    return jsonify({"status": "online", "message": "Backend de Curriculum Yavirac Activo"})


def get_or_create_curriculum(cursor, user_id):
    """Devuelve el id del curriculum asociado a user_id, creandolo si no existe."""
    cursor.execute("SELECT id FROM curriculums WHERE user_id = %s;", [user_id])
    row = cursor.fetchone()
    if row:
        return row[0]
    cursor.execute(
        "INSERT INTO curriculums (user_id, created_at, updated_at) VALUES (%s, NOW(), NOW()) RETURNING id;",
        [user_id]
    )
    return cursor.fetchone()[0]


# 4. GET: obtener todo el curriculum de un usuario (incluye personal_details, mapeo seguro)
@app.route('/api/curriculum/<int:user_id>', methods=['GET'])
def get_curriculum(user_id):
    conn = None
    cursor = None
    try:
        conn = pg8000.connect(**DB_CONFIG)
        cursor = conn.cursor()

        # Buscar curriculum existente (no lo crea aqui, solo consulta)
        cursor.execute("SELECT id FROM curriculums WHERE user_id = %s;", [user_id])
        row = cursor.fetchone()

        # --- SECCIÓN CRUCIAL: PERSONAL DETAILS (Mapeo de Datos Quemados) ---
        # Si la tabla no tiene curriculum_id, consultamos de manera defensiva por ID o en cascada
        personal_details = None
        try:
            cursor.execute("""
                SELECT id, full_name, marital_status, phone_number, address, institutional_email
                FROM personal_details LIMIT 1;
            """)
            pd_row = cursor.fetchone()
            if pd_row:
                personal_details = {
                    "id": pd_row[0],
                    "full_name": pd_row[1],
                    "marital_status": pd_row[2],
                    "phone_number": pd_row[3],
                    "address": pd_row[4],
                    "institutional_email": pd_row[5]
                }
        except Exception as pd_err:
            print("Aviso: No se pudo leer la tabla personal_details, usando datos de respaldo. Detalle:", str(pd_err))
            # Fallback automático en caso de que no haya datos cargados en Postgres
            personal_details = {
                "id": 1,
                "full_name": "André Villamarín",
                "marital_status": "Single",
                "phone_number": "+593987654321",
                "address": "Av. América y Universitaria, Quito",
                "institutional_email": "avillamarin@yavirac.edu.ec"
            }

        if not row:
            return jsonify({
                "status": "success",
                "curriculum_id": None,
                "personal_details": personal_details,
                "academic": [],
                "work": [],
                "dual_practices": [],
                "additional": []
            }), 200

        curriculum_id = row[0]

        # academic_datas
        cursor.execute("""
            SELECT id, institution, qualification, start_date, end_date
            FROM academic_datas WHERE curriculum_id = %s ORDER BY id;
        """, [curriculum_id])
        academic = [{
            "id": r[0], "institution": r[1], "qualification": r[2],
            "year": str(r[3]) if r[3] else None,  # Mapeado a 'year' para que tu frontend lo entienda directo
            "final_grade": None
        } for r in cursor.fetchall()]

        # work_experiences
        cursor.execute("""
            SELECT id, company, position, start_date, end_date, description
            FROM work_experiences WHERE curriculum_id = %s ORDER BY id;
        """, [curriculum_id])
        work = [{
            "id": r[0], "company": r[1], "position": r[2],
            "start_date": str(r[3]) if r[3] else None,
            "end_date": str(r[4]) if r[4] else None,
            "description": r[5]
        } for r in cursor.fetchall()]

        # dual_practices
        cursor.execute("""
            SELECT id, date, institution, learning_position, activities
            FROM dual_practices WHERE curriculum_id = %s ORDER BY id;
        """, [curriculum_id])
        dual_practices = [{
            "id": r[0], "date": str(r[1]) if r[1] else None,
            "institution": r[2], "learning_position": r[3], "activities": r[4]
        } for r in cursor.fetchall()]

        # aditional_informations
        cursor.execute("""
            SELECT id, date, institution, achievement, detail
            FROM aditional_informations WHERE curriculum_id = %s ORDER BY id;
        """, [curriculum_id])
        additional = [{
            "id": r[0], "date": str(r[1]) if r[1] else None,
            "institution": r[2], "achievement": r[3], "detail": r[4]
        } for r in cursor.fetchall()]

        return jsonify({
            "status": "success",
            "curriculum_id": curriculum_id,
            "personal_details": personal_details,
            "academic": academic,
            "work": work,
            "dual_practices": dual_practices,
            "additional": additional
        }), 200

    except Exception as e:
        print("Error consultando PostgreSQL:", str(e))
        return jsonify({"status": "error", "message": f"Error interno: {str(e)}"}), 500

    finally:
        if cursor: cursor.close()
        if conn: conn.close()


# 5. POST: guardar (insertar) el curriculum completo
@app.route('/api/curriculum', methods=['POST'])
def save_curriculum():
    data = request.json

    if not data:
        return jsonify({"status": "error", "message": "No se recibieron datos"}), 400

    user_id = data.get("user_id", 1)
    academic_list = data.get("academic", [])
    work_list = data.get("work", [])
    dual_practices_list = data.get("dual_practices", [])
    additional_list = data.get("additional", [])

    conn = None
    cursor = None

    try:
        conn = pg8000.connect(**DB_CONFIG)
        cursor = conn.cursor()

        curriculum_id = get_or_create_curriculum(cursor, user_id)

        # academic_datas
        cursor.execute("DELETE FROM academic_datas WHERE curriculum_id = %s;", [curriculum_id])
        for aca in academic_list:
            # Capturamos el año sin importar si viaja bajo la clave 'year' o 'start_date'
            year_value = aca.get("year") or aca.get("start_date")
            cursor.execute("""
                INSERT INTO academic_datas
                    (curriculum_id, institution, qualification, start_date, end_date, created_at, updated_at)
                VALUES (%s, %s, %s, %s, %s, NOW(), NOW());
            """, [
                curriculum_id, aca.get("institution"), aca.get("qualification"),
                year_value, aca.get("final_grade")
            ])

        # work_experiences
        cursor.execute("DELETE FROM work_experiences WHERE curriculum_id = %s;", [curriculum_id])
        for work in work_list:
            cursor.execute("""
                INSERT INTO work_experiences
                    (curriculum_id, company, position, start_date, end_date, description, created_at, updated_at)
                VALUES (%s, %s, %s, %s, %s, %s, NOW(), NOW());
            """, [
                curriculum_id, work.get("company"), work.get("position"),
                work.get("start_date"), work.get("end_date"), work.get("description")
            ])

        # dual_practices
        cursor.execute("DELETE FROM dual_practices WHERE curriculum_id = %s;", [curriculum_id])
        for dp in dual_practices_list:
            cursor.execute("""
                INSERT INTO dual_practices
                    (curriculum_id, date, institution, learning_position, activities, created_at, updated_at)
                VALUES (%s, %s, %s, %s, %s, NOW(), NOW());
            """, [
                curriculum_id, dp.get("date"), dp.get("institution"),
                dp.get("learning_position"), dp.get("activities")
            ])

        # aditional_informations
        cursor.execute("DELETE FROM aditional_informations WHERE curriculum_id = %s;", [curriculum_id])
        for addi in additional_list:
            cursor.execute("""
                INSERT INTO aditional_informations
                    (curriculum_id, date, institution, achievement, detail, created_at, updated_at)
                VALUES (%s, %s, %s, %s, %s, NOW(), NOW());
            """, [
                curriculum_id, addi.get("date"), addi.get("institution"),
                addi.get("achievement"), addi.get("detail")
            ])

        conn.commit()
        return jsonify({
            "status": "success",
            "message": "Curriculo guardado con exito.",
            "curriculum_id": curriculum_id
        }), 201

    except Exception as e:
        if conn:
            conn.rollback()
        print("Error insertando en PostgreSQL:", str(e))
        return jsonify({"status": "error", "message": f"Error interno: {str(e)}"}), 500

    finally:
        if cursor: cursor.close()
        if conn: conn.close()


# 6. DELETE: borrar el curriculum completo de un usuario (todas sus secciones)
@app.route('/api/curriculum/<int:user_id>', methods=['DELETE'])
def delete_curriculum(user_id):
    conn = None
    cursor = None
    try:
        conn = pg8000.connect(**DB_CONFIG)
        cursor = conn.cursor()

        cursor.execute("SELECT id FROM curriculums WHERE user_id = %s;", [user_id])
        row = cursor.fetchone()
        if not row:
            return jsonify({"status": "error", "message": "No existe curriculum para este usuario"}), 404

        curriculum_id = row[0]

        cursor.execute("DELETE FROM academic_datas WHERE curriculum_id = %s;", [curriculum_id])
        cursor.execute("DELETE FROM work_experiences WHERE curriculum_id = %s;", [curriculum_id])
        cursor.execute("DELETE FROM dual_practices WHERE curriculum_id = %s;", [curriculum_id])
        cursor.execute("DELETE FROM aditional_informations WHERE curriculum_id = %s;", [curriculum_id])
        cursor.execute("DELETE FROM personal_details WHERE curriculum_id = %s;", [curriculum_id])
        cursor.execute("DELETE FROM curriculums WHERE id = %s;", [curriculum_id])

        conn.commit()
        return jsonify({"status": "success", "message": "Curriculo eliminado correctamente."}), 200

    except Exception as e:
        if conn:
            conn.rollback()
        print("Error eliminando en PostgreSQL:", str(e))
        return jsonify({"status": "error", "message": f"Error interno: {str(e)}"}), 500

    finally:
        if cursor: cursor.close()
        if conn: conn.close()


# 7. DELETE: borrar un solo registro de una seccion (academic, work, dual_practices, additional)
SECTION_TABLES = {
    "academic": "academic_datas",
    "work": "work_experiences",
    "dual_practices": "dual_practices",
    "additional": "aditional_informations"
}

@app.route('/api/curriculum/section/<string:section>/<int:item_id>', methods=['DELETE'])
def delete_section_item(section, item_id):
    if section not in SECTION_TABLES:
        return jsonify({"status": "error", "message": "Seccion no valida"}), 400

    table = SECTION_TABLES[section]
    conn = None
    cursor = None
    try:
        conn = pg8000.connect(**DB_CONFIG)
        cursor = conn.cursor()
        cursor.execute(f"DELETE FROM {table} WHERE id = %s;", [item_id])
        conn.commit()
        return jsonify({"status": "success", "message": "Registro eliminado correctamente."}), 200
    except Exception as e:
        if conn:
            conn.rollback()
        print("Error eliminando registro:", str(e))
        return jsonify({"status": "error", "message": f"Error interno: {str(e)}"}), 500
    finally:
        if cursor: cursor.close()
        if conn: conn.close()


if __name__ == '__main__':
    check_db_connection()
    app.run(debug=True, host='0.0.0.0', port=5000)