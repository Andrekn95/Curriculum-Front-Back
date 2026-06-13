// ================================
// TABLA: personal_details (solo lectura)
// ================================
export interface PersonalDetails {
  id: number;
  full_name: string;
  marital_status: string;
  phone_number: string;
  address: string;
  institutional_email: string;
}

// ================================
// TABLA: academic_datas
// ================================
export interface AcademicData {
  id?: number;
  curriculum_id?: number;

  year: string;
  institution: string;
  qualification: string;
  final_grade: string;
  started_date?: string;
  ended_date?: string;
}

// ================================
// TABLA: work_experiences
// ================================
export interface WorkExperience {
  id?: number;
  curriculum_id?: number;

  company: string;
  position: string;
  start_date: string;
  end_date: string;
  description: string; // antes "activities"
}

// ================================
// TABLA: dual_practices
// ================================
export interface DualPractice {
  id?: number;
  curriculum_id?: number;

  date: string;
  institution: string;
  learning_position: string;
  activities: string;
}

// ================================
// TABLA: aditional_informations
// ================================
export interface AdditionalInformation {
  id?: number;              
  curriculum_id?: number;  
  date: string;            
  institution: string;      
  achievement?: string;    
  detail?: string;       
}

// ================================
// FORMULARIO COMPLETO DEL CV
// ================================
export interface CurriculumFormData {
  academicDatas: AcademicData[];
  workExperiences: WorkExperience[];
  dualPractices: DualPractice[];
  additionalInformations: AdditionalInformation[];
}

// ================================
// PAYLOAD GENERAL
// ================================
export interface CurriculumPayload {
  user_id: number;

  academicDatas: AcademicData[];
  workExperiences: WorkExperience[];
  dualPractices: DualPractice[];
  additionalInformations: AdditionalInformation[];
}

// ================================
// RESPUESTA GET /api/curriculum/<user_id>
// ================================
export interface CurriculumGetResponse {
  status: string;
  curriculum_id: number | null;
  personal_details: PersonalDetails | null;
  academic: AcademicData[];
  work: WorkExperience[];
  dual_practices: DualPractice[];
  additional: AdditionalInformation[];
}