// src/services/curriculum.service.ts
import axios from "axios";
import {
  CurriculumFormData,
  CurriculumGetResponse,
  PersonalDetails,
} from "../types/curriculum.types";

const BASE_URL = "http://192.168.100.3:5000";

const api = axios.create({
  baseURL: BASE_URL,
  timeout: 10000,
  headers: { "Content-Type": "application/json" },
});

export const buildCurriculumPayload = (data: CurriculumFormData, user_id: number) => ({
  user_id,
  academic: data.academicDatas.map((a) => ({
    institution: a.institution,
    qualification: a.qualification,
   
    year: a.year, 
    final_grade: a.final_grade,
  })),
  work: data.workExperiences.map((w) => ({
    company: w.company,
    position: w.position,
    start_date: w.start_date,
    end_date: w.end_date,
    description: w.description,
  })),
  dual_practices: data.dualPractices.map((d) => ({
    date: d.date,
    institution: d.institution,
    learning_position: d.learning_position,
    activities: d.activities,
  })),
  additional: data.additionalInformations.map((ad) => ({
    date: ad.date,
    institution: ad.institution,
    achievement: ad.achievement,
    detail: ad.detail,
  })),
});

export const saveCurriculum = async (data: CurriculumFormData, user_id: number = 3) => {
  const payload = buildCurriculumPayload(data, user_id);
  console.log("📦 Payload enviado:", JSON.stringify(payload, null, 2));
  const response = await api.post("/api/curriculum", payload);
  return response.data;
};

export const getCurriculum = async (user_id: number = 3): Promise<CurriculumGetResponse> => {
  const response = await api.get(`/api/curriculum/${user_id}`);
  return response.data;
};

// ─── OBTENER SOLO PERSONAL DETAILS (Mapeo Defensivo y Logs) ──────
export const getPersonalDetails = async (user_id: number = 3): Promise<PersonalDetails | null> => {
  try {
    const response = await api.get(`/api/curriculum/${user_id}`);
    
    console.log(`🔍 [HTTP GET] /api/curriculum/${user_id} respuesta:`, JSON.stringify(response.data, null, 2));

   
    if (!response.data) return null;

    if (response.data.personal_details) {
      return response.data.personal_details;
    }
    
    if (response.data.full_name || response.data.institutional_email) {
      return response.data as unknown as PersonalDetails;
    }

    return null;
  } catch (error) {
    console.error(`❌ Error en getPersonalDetails para user_id ${user_id}:`, error);
    return null;
  }
};

export const deleteCurriculum = async (user_id: number = 3) => {
  const response = await api.delete(`/api/curriculum/${user_id}`);
  return response.data;
};


export const deleteCurriculumItem = async (section: string, item_id: number) => {
  const response = await api.delete(`/api/curriculum/section/${section}/${item_id}`);
  return response.data;
};

export default api;