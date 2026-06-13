import React, { useEffect, useState } from "react";
import { View, Text, ActivityIndicator, StyleSheet } from "react-native";
import { globalStyles, colors } from "../../styles/globalStyles";
import { getPersonalDetails } from "../../services/curriculum.service";
import { PersonalDetails } from "../../types/curriculum.types";


export default function CurriculumHeader() {
  const [personalData, setPersonalData] = useState<PersonalDetails | null>(null);
  const [loading, setLoading] = useState<boolean>(true);

  useEffect(() => {
    const loadHeaderData = async () => {
      try {
        // Consumimos directamente tu servicio con el ID por defecto (3)
        const data = await getPersonalDetails(3);
        setPersonalData(data);
      } catch (error) {
        console.error("Error al obtener detalles personales en Header:", error);
      } finally {
        setLoading(false);
      }
    };

    loadHeaderData();
  }, []);

  // 🔄 Estado de carga estilizado con los colores de tu archivo
  if (loading) {
    return (
      <View style={[globalStyles.tableRowCard, styles.centerContent]}>
        <ActivityIndicator size="small" color={colors.primary} />
        <Text style={[globalStyles.tableCellText, { marginTop: 8 }]}>
          Sincronizando información del estudiante...
        </Text>
      </View>
    );
  }

  if (!personalData) {
    return (
      <View style={globalStyles.tableRowCard}>
        <Text style={globalStyles.errorText}>
          No se pudo cargar la información de identidad del usuario.
        </Text>
      </View>
    );
  }

  return (
    <View style={globalStyles.tableRowCard}>
      
      <View style={styles.profileRow}>
        <View style={styles.avatarCircle}>
          <Text style={styles.avatarText}>
            {personalData.full_name ? personalData.full_name.charAt(0).toUpperCase() : "U"}
          </Text>
        </View>
        <View style={styles.profileInfo}>
          <Text style={globalStyles.title1}>{personalData.full_name}</Text>
          <Text style={globalStyles.subtitle}>Ficha Informativa Institucional</Text>
        </View>
      </View>

      {/* Título de la sección adaptado a tus bordes */}
      <Text style={globalStyles.title2}>1. DATOS PERSONALES</Text>

      {/* Tabla de visualización de datos estáticos */}
      <View style={styles.tableContainer}>
        
        <View style={styles.dataRow}>
          <Text style={[globalStyles.title3, styles.cellWidth30]}>Estado Civil:</Text>
          <Text style={[globalStyles.tableCellTextBold, styles.cellWidth70]}>
            {personalData.marital_status || "No especificado"}
          </Text>
        </View>

        <View style={styles.dataRow}>
          <Text style={[globalStyles.title3, styles.cellWidth30]}>Teléfono:</Text>
          <Text style={[globalStyles.tableCellText, styles.cellWidth70]}>
            {personalData.phone_number || "No registrado"}
          </Text>
        </View>

        <View style={styles.dataRow}>
          <Text style={[globalStyles.title3, styles.cellWidth30]}>Domicilio:</Text>
          <Text style={[globalStyles.tableCellText, styles.cellWidth70]}>
            {personalData.address || "No registrada"}
          </Text>
        </View>

        <View style={styles.dataRow}>
          <Text style={[globalStyles.title3, styles.cellWidth30]}>Email Inst.:</Text>
          <Text 
            style={[globalStyles.tableCellTextBold, styles.cellWidth70, { color: colors.primaryLight }]}
            numberOfLines={1}
            adjustsFontSizeToFit
          >
            {personalData.institutional_email}
          </Text>
        </View>

      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  centerContent: {
    alignItems: "center",
    justifyContent: "center",
    paddingVertical: 24,
  },
  profileRow: {
    flexDirection: "row",
    alignItems: "center",
    marginBottom: 8,
  },
  avatarCircle: {
    width: 50,
    height: 50,
    borderRadius: 25,
    backgroundColor: colors.primary,
    alignItems: "center",
    justifyContent: "center",
    marginRight: 14,
  },
  avatarText: {
    color: colors.white,
    fontSize: 22,
    fontWeight: "800",
  },
  profileInfo: {
    flex: 1,
    justifyContent: "center",
  },
  tableContainer: {
    marginTop: 4,
    gap: 10,
  },
  dataRow: {
    flexDirection: "row",
    alignItems: "flex-start",
    justifyContent: "space-between",
  },
  cellWidth30: {
    width: "30%",
    marginBottom: 0, 
  },
  cellWidth70: {
    width: "70%",
    textAlign: "left",
  },
});