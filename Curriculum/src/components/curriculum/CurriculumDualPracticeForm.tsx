// src/components/curriculum/CurriculumDualPracticeForm.tsx
import React from "react";
import { View, Text, TextInput, TouchableOpacity } from "react-native";
import { useFieldArray, Control, FieldErrors, Controller } from "react-hook-form";
import { CurriculumFormData, DualPractice } from "../../types/curriculum.types";
import { globalStyles } from "../../styles/globalStyles";

interface Props {
  control: Control<CurriculumFormData>;
  errors: FieldErrors<CurriculumFormData>;
}

const emptyDualPractice: DualPractice = {
  date: "",
  institution: "",
  learning_position: "",
  activities: "",
};

const CurriculumDualPracticeForm: React.FC<Props> = ({ control, errors }) => {
  const { fields, append, remove } = useFieldArray({ control, name: "dualPractices" });

  return (
    <View>
      {/* Encabezado */}
      <View style={globalStyles.sectionHeaderRow}>
        <Text style={globalStyles.title2}>3. PRÁCTICAS DUALES</Text>
        <TouchableOpacity style={globalStyles.btnAdd} onPress={() => append(emptyDualPractice)} activeOpacity={0.7}>
          <Text style={globalStyles.btnAddText}>+</Text>
        </TouchableOpacity>
      </View>

      {/* Estado vacío */}
      {fields.length === 0 && (
        <View style={globalStyles.emptyCard}>
          <Text style={globalStyles.emptyText}>
            Sin prácticas duales registradas.{"\n"}
            Presiona <Text style={globalStyles.emptyTextBold}>+</Text> para agregar una.
          </Text>
        </View>
      )}

      {/* Tarjetas */}
      {fields.map((field, index) => (
        <View key={field.id} style={globalStyles.tableRowCard}>

          {/* Badge + botón eliminar */}
          <View style={globalStyles.badgeRow}>
            <View style={globalStyles.badge}>
              <Text style={globalStyles.badgeText}>Registro #{index + 1}</Text>
            </View>
            <TouchableOpacity style={globalStyles.btnRemove} onPress={() => remove(index)} activeOpacity={0.7}>
              <Text style={globalStyles.btnRemoveText}>−</Text>
            </TouchableOpacity>
          </View>

          {/* Fecha */}
          <Text style={globalStyles.title3}>Fecha</Text>
          <Controller
            control={control}
            name={`dualPractices.${index}.date`}
            rules={{ required: "La fecha es requerida" }}
            render={({ field: { onChange, onBlur, value } }) => (
              <TextInput
                style={[globalStyles.input, errors.dualPractices?.[index]?.date && globalStyles.inputError]}
                placeholder="Ej. 2023-05-10"
                placeholderTextColor="#94a3b8"
                onBlur={onBlur}
                onChangeText={onChange}
                value={value}
              />
            )}
          />
          {errors.dualPractices?.[index]?.date && (
            <Text style={globalStyles.errorText}>{errors.dualPractices[index]?.date?.message}</Text>
          )}

          {/* Institución */}
          <Text style={globalStyles.title3}>Institución</Text>
          <Controller
            control={control}
            name={`dualPractices.${index}.institution`}
            rules={{ required: "La institución es requerida" }}
            render={({ field: { onChange, onBlur, value } }) => (
              <TextInput
                style={[globalStyles.input, errors.dualPractices?.[index]?.institution && globalStyles.inputError]}
                placeholder="Ej. Ministerio de Turismo"
                placeholderTextColor="#94a3b8"
                onBlur={onBlur}
                onChangeText={onChange}
                value={value}
              />
            )}
          />
          {errors.dualPractices?.[index]?.institution && (
            <Text style={globalStyles.errorText}>{errors.dualPractices[index]?.institution?.message}</Text>
          )}

          {/* Puesto de Aprendizaje */}
          <Text style={globalStyles.title3}>Puesto de Aprendizaje</Text>
          <Controller
            control={control}
            name={`dualPractices.${index}.learning_position`}
            rules={{ required: "El puesto es requerido" }}
            render={({ field: { onChange, onBlur, value } }) => (
              <TextInput
                style={[globalStyles.input, errors.dualPractices?.[index]?.learning_position && globalStyles.inputError]}
                placeholder="Ej. Guía Turístico / Coordinador"
                placeholderTextColor="#94a3b8"
                onBlur={onBlur}
                onChangeText={onChange}
                value={value}
              />
            )}
          />
          {errors.dualPractices?.[index]?.learning_position && (
            <Text style={globalStyles.errorText}>{errors.dualPractices[index]?.learning_position?.message}</Text>
          )}

          {/* Actividades Desarrolladas */}
          <Text style={globalStyles.title3}>Actividades Desarrolladas</Text>
          <Controller
            control={control}
            name={`dualPractices.${index}.activities`}
            rules={{ required: "Las actividades son requeridas" }}
            render={({ field: { onChange, onBlur, value } }) => (
              <TextInput
                style={[globalStyles.input, errors.dualPractices?.[index]?.activities && globalStyles.inputError, { height: 90, textAlignVertical: "top" }]}
                placeholder="Describe las actividades realizadas..."
                placeholderTextColor="#94a3b8"
                multiline
                numberOfLines={4}
                onBlur={onBlur}
                onChangeText={onChange}
                value={value}
              />
            )}
          />
          {errors.dualPractices?.[index]?.activities && (
            <Text style={globalStyles.errorText}>{errors.dualPractices[index]?.activities?.message}</Text>
          )}

        </View>
      ))}
    </View>
  );
};

export default CurriculumDualPracticeForm;