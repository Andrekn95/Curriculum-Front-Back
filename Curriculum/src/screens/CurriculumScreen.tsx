// src/screens/CurriculumScreen.tsx
import React, { useState } from "react"; // <-- Agregamos useState
import { View, Text, ScrollView, TouchableOpacity, Keyboard } from "react-native";
import { useForm } from "react-hook-form";

import { CurriculumFormData } from "../types/curriculum.types";
import { globalStyles } from "../styles/globalStyles";
import { saveCurriculum } from "../services/curriculum.service";

import CurriculumAcademicForm from "../components/curriculum/CurriculumAcademicForm";
import CurriculumWorkForm from "../components/curriculum/CurriculumWorkForm";
import CurriculumAdditionalForm from "../components/curriculum/CurriculumAdditionalForm";
import CurriculumDualPracticeForm from "../components/curriculum/CurriculumDualPracticeForm";
import CurriculumHeader from "../components/curriculum/CurriculumHeader";

const defaultValues: CurriculumFormData = {
  academicDatas: [],
  workExperiences: [],
  dualPractices: [],
  additionalInformations: [],
};

const CurriculumScreen: React.FC = () => {
  // Estado local para controlar el mensaje de éxito visual en el botón
  const [isSuccess, setIsSuccess] = useState(false);

  const {
    control,
    handleSubmit,
    formState: { errors, isSubmitting },
  } = useForm<CurriculumFormData>({ defaultValues });

 const onSubmit = async (data: CurriculumFormData) => {
    Keyboard.dismiss();
    console.log("🚀 Enviando datos del CV al servidor...");
    
    try {
      // 1. Guardamos los datos
      await saveCurriculum(data, 3); 
      console.log("🎯 Guardado exitoso en base de datos.");

      // 2. Olvídate de alertas o retardos: activamos el éxito directo en el botón
      setIsSuccess(true);

    } catch (error) {
      console.error("❌ Error al intentar guardar:", error);
      setIsSuccess(false);
    }
  };
  return (
    <View style={globalStyles.screenContainer}>
      <ScrollView contentContainerStyle={globalStyles.scrollContent}>

        <Text style={globalStyles.title1}>CV Estandarizado</Text>
        <Text style={globalStyles.subtitle}>
          Completa cada sección y presiona Guardar al finalizar.
        </Text>
        
        <CurriculumHeader />
        <CurriculumAcademicForm control={control} errors={errors} />
        <CurriculumWorkForm control={control} errors={errors} />
        <CurriculumDualPracticeForm control={control} errors={errors} />
        <CurriculumAdditionalForm control={control} errors={errors} />

        {/* Botón dinámico con tres estados: Normal, Guardando y Éxito */}
        <TouchableOpacity
          style={[
            globalStyles.btnSave, 
            isSubmitting && globalStyles.btnSaveDisabled,
            isSuccess && { backgroundColor: "#2e7d32" } // Cambia a verde en caso de éxito
          ]}
          onPress={handleSubmit(onSubmit)}
          disabled={isSubmitting || isSuccess}
          activeOpacity={0.8}
        >
          <Text style={globalStyles.btnSaveText}>
            {isSubmitting 
              ? "Guardando..." 
              : isSuccess 
                ? "¡CV Guardado con Éxito! ✅" 
                : "Guardar CV"
            }
          </Text>
        </TouchableOpacity>

      </ScrollView>
    </View>
  );
};

export default CurriculumScreen;