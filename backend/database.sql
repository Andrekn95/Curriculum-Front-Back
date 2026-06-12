--
-- PostgreSQL database dump
--

\restrict PnsOp0aPKxqMpcTjco2wGJ6Xw5KXq8bqhE9CfIrEPfAp9tow2ODClGzc27RoznP

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.3

-- Started on 2026-06-12 10:57:50

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 17586)
-- Name: academic_datas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.academic_datas (
    id bigint NOT NULL,
    curriculum_id bigint NOT NULL,
    institution character varying(255) NOT NULL,
    qualification character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    year character varying(4),
    final_grade character varying(50),
    start_date character varying(255),
    end_date character varying(255)
);


ALTER TABLE public.academic_datas OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 17596)
-- Name: academic_datas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.academic_datas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.academic_datas_id_seq OWNER TO postgres;

--
-- TOC entry 5303 (class 0 OID 0)
-- Dependencies: 220
-- Name: academic_datas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.academic_datas_id_seq OWNED BY public.academic_datas.id;


--
-- TOC entry 221 (class 1259 OID 17597)
-- Name: academic_periods; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.academic_periods (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    start_date character varying(255) NOT NULL,
    end_date character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.academic_periods OWNER TO postgres;

--
-- TOC entry 5304 (class 0 OID 0)
-- Dependencies: 221
-- Name: COLUMN academic_periods.start_date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.academic_periods.start_date IS 'Formato dd/mm/yyyy';


--
-- TOC entry 5305 (class 0 OID 0)
-- Dependencies: 221
-- Name: COLUMN academic_periods.end_date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.academic_periods.end_date IS 'Formato dd/mm/yyyy';


--
-- TOC entry 222 (class 1259 OID 17604)
-- Name: academic_periods_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.academic_periods_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.academic_periods_id_seq OWNER TO postgres;

--
-- TOC entry 5306 (class 0 OID 0)
-- Dependencies: 222
-- Name: academic_periods_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.academic_periods_id_seq OWNED BY public.academic_periods.id;


--
-- TOC entry 223 (class 1259 OID 17605)
-- Name: aditional_informations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.aditional_informations (
    id bigint NOT NULL,
    curriculum_id bigint NOT NULL,
    date character varying(255) NOT NULL,
    institution character varying(255) NOT NULL,
    achievement character varying(255),
    detail text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.aditional_informations OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 17616)
-- Name: aditional_informations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.aditional_informations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.aditional_informations_id_seq OWNER TO postgres;

--
-- TOC entry 5307 (class 0 OID 0)
-- Dependencies: 224
-- Name: aditional_informations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.aditional_informations_id_seq OWNED BY public.aditional_informations.id;


--
-- TOC entry 225 (class 1259 OID 17617)
-- Name: attendance_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendance_records (
    id bigint NOT NULL,
    internship_id bigint NOT NULL,
    date character varying(255) NOT NULL,
    entry_time time(0) without time zone NOT NULL,
    exit_time time(0) without time zone NOT NULL,
    lunch_time_start time(0) without time zone NOT NULL,
    lunch_time_end time(0) without time zone NOT NULL,
    total_hours integer NOT NULL,
    observations text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.attendance_records OWNER TO postgres;

--
-- TOC entry 5308 (class 0 OID 0)
-- Dependencies: 225
-- Name: TABLE attendance_records; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.attendance_records IS 'Registro de asistencia';


--
-- TOC entry 5309 (class 0 OID 0)
-- Dependencies: 225
-- Name: COLUMN attendance_records.date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.attendance_records.date IS 'Formato dd/mm/yyyy';


--
-- TOC entry 226 (class 1259 OID 17630)
-- Name: attendance_records_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendance_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendance_records_id_seq OWNER TO postgres;

--
-- TOC entry 5310 (class 0 OID 0)
-- Dependencies: 226
-- Name: attendance_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendance_records_id_seq OWNED BY public.attendance_records.id;


--
-- TOC entry 227 (class 1259 OID 17631)
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration bigint NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 17639)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration bigint NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17647)
-- Name: careers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.careers (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.careers OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 17652)
-- Name: careers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.careers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.careers_id_seq OWNER TO postgres;

--
-- TOC entry 5311 (class 0 OID 0)
-- Dependencies: 230
-- Name: careers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.careers_id_seq OWNED BY public.careers.id;


--
-- TOC entry 231 (class 1259 OID 17653)
-- Name: companies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.companies (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    ruc character varying(255) NOT NULL,
    address text NOT NULL,
    phone character varying(255),
    email character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.companies OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 17662)
-- Name: companies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.companies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.companies_id_seq OWNER TO postgres;

--
-- TOC entry 5312 (class 0 OID 0)
-- Dependencies: 232
-- Name: companies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.companies_id_seq OWNED BY public.companies.id;


--
-- TOC entry 233 (class 1259 OID 17663)
-- Name: curriculums; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.curriculums (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.curriculums OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 17668)
-- Name: curriculums_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.curriculums_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.curriculums_id_seq OWNER TO postgres;

--
-- TOC entry 5313 (class 0 OID 0)
-- Dependencies: 234
-- Name: curriculums_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.curriculums_id_seq OWNED BY public.curriculums.id;


--
-- TOC entry 235 (class 1259 OID 17669)
-- Name: document_headers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.document_headers (
    id bigint NOT NULL,
    code character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    title character varying(255),
    macro_process character varying(255),
    process character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.document_headers OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 17677)
-- Name: document_headers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.document_headers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.document_headers_id_seq OWNER TO postgres;

--
-- TOC entry 5314 (class 0 OID 0)
-- Dependencies: 236
-- Name: document_headers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.document_headers_id_seq OWNED BY public.document_headers.id;


--
-- TOC entry 237 (class 1259 OID 17678)
-- Name: dual_practices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dual_practices (
    id bigint NOT NULL,
    date character varying(255) NOT NULL,
    institution character varying(255) NOT NULL,
    learning_position character varying(255) NOT NULL,
    activities text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    curriculum_id bigint
);


ALTER TABLE public.dual_practices OWNER TO postgres;

--
-- TOC entry 5315 (class 0 OID 0)
-- Dependencies: 237
-- Name: COLUMN dual_practices.date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dual_practices.date IS 'Periodo de fase práctica';


--
-- TOC entry 5316 (class 0 OID 0)
-- Dependencies: 237
-- Name: COLUMN dual_practices.institution; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dual_practices.institution IS 'Empresa formadora';


--
-- TOC entry 238 (class 1259 OID 17688)
-- Name: dual_practices_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dual_practices_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dual_practices_id_seq OWNER TO postgres;

--
-- TOC entry 5317 (class 0 OID 0)
-- Dependencies: 238
-- Name: dual_practices_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dual_practices_id_seq OWNED BY public.dual_practices.id;


--
-- TOC entry 239 (class 1259 OID 17689)
-- Name: evaluation_details; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.evaluation_details (
    id bigint NOT NULL,
    evaluation_id bigint NOT NULL,
    type character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    sub_type character varying(255) NOT NULL,
    score numeric(5,2) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.evaluation_details OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 17700)
-- Name: evaluation_details_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.evaluation_details_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.evaluation_details_id_seq OWNER TO postgres;

--
-- TOC entry 5318 (class 0 OID 0)
-- Dependencies: 240
-- Name: evaluation_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.evaluation_details_id_seq OWNED BY public.evaluation_details.id;


--
-- TOC entry 241 (class 1259 OID 17701)
-- Name: evaluations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.evaluations (
    id bigint NOT NULL,
    internship_id bigint NOT NULL,
    company_score numeric(5,2),
    institution_score numeric(5,2),
    final_score numeric(5,2),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.evaluations OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 17706)
-- Name: evaluations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.evaluations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.evaluations_id_seq OWNER TO postgres;

--
-- TOC entry 5319 (class 0 OID 0)
-- Dependencies: 242
-- Name: evaluations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.evaluations_id_seq OWNED BY public.evaluations.id;


--
-- TOC entry 243 (class 1259 OID 17707)
-- Name: expected_achievements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.expected_achievements (
    id bigint NOT NULL,
    semester_id bigint NOT NULL,
    description text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.expected_achievements OWNER TO postgres;

--
-- TOC entry 5320 (class 0 OID 0)
-- Dependencies: 243
-- Name: TABLE expected_achievements; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.expected_achievements IS 'Logro esperado';


--
-- TOC entry 244 (class 1259 OID 17715)
-- Name: expected_achievements_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.expected_achievements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.expected_achievements_id_seq OWNER TO postgres;

--
-- TOC entry 5321 (class 0 OID 0)
-- Dependencies: 244
-- Name: expected_achievements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.expected_achievements_id_seq OWNED BY public.expected_achievements.id;


--
-- TOC entry 245 (class 1259 OID 17716)
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection character varying(255) NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 17729)
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO postgres;

--
-- TOC entry 5322 (class 0 OID 0)
-- Dependencies: 246
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 247 (class 1259 OID 17730)
-- Name: generated_documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.generated_documents (
    id bigint NOT NULL,
    internship_id bigint NOT NULL,
    type character varying(255) NOT NULL,
    generated_by bigint NOT NULL,
    file_path character varying(255),
    generated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.generated_documents OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 17741)
-- Name: generated_documents_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.generated_documents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.generated_documents_id_seq OWNER TO postgres;

--
-- TOC entry 5323 (class 0 OID 0)
-- Dependencies: 248
-- Name: generated_documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.generated_documents_id_seq OWNED BY public.generated_documents.id;


--
-- TOC entry 249 (class 1259 OID 17742)
-- Name: internships; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.internships (
    id bigint NOT NULL,
    student_id bigint NOT NULL,
    teacher_id bigint NOT NULL,
    tutor_id bigint NOT NULL,
    company_id bigint NOT NULL,
    career_id bigint NOT NULL,
    academic_period_id bigint NOT NULL,
    internship_objective text NOT NULL,
    start_date character varying(4) NOT NULL,
    end_date character varying(4) NOT NULL,
    status character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.internships OWNER TO postgres;

--
-- TOC entry 5324 (class 0 OID 0)
-- Dependencies: 249
-- Name: COLUMN internships.internship_objective; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.internships.internship_objective IS 'Objetivo de la fase práctica';


--
-- TOC entry 250 (class 1259 OID 17758)
-- Name: internships_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.internships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.internships_id_seq OWNER TO postgres;

--
-- TOC entry 5325 (class 0 OID 0)
-- Dependencies: 250
-- Name: internships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.internships_id_seq OWNED BY public.internships.id;


--
-- TOC entry 251 (class 1259 OID 17759)
-- Name: job_batches; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO postgres;

--
-- TOC entry 252 (class 1259 OID 17771)
-- Name: jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO postgres;

--
-- TOC entry 253 (class 1259 OID 17782)
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO postgres;

--
-- TOC entry 5326 (class 0 OID 0)
-- Dependencies: 253
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 254 (class 1259 OID 17783)
-- Name: learning_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.learning_logs (
    id bigint NOT NULL,
    internship_id bigint NOT NULL,
    week integer NOT NULL,
    date character varying(255) NOT NULL,
    department character varying(255) NOT NULL,
    activities text NOT NULL,
    learned text NOT NULL,
    observations text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.learning_logs OWNER TO postgres;

--
-- TOC entry 5327 (class 0 OID 0)
-- Dependencies: 254
-- Name: TABLE learning_logs; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.learning_logs IS 'Informe de aprendizaje';


--
-- TOC entry 5328 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN learning_logs.learned; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.learning_logs.learned IS 'actividades autónomas';


--
-- TOC entry 255 (class 1259 OID 17795)
-- Name: learning_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.learning_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.learning_logs_id_seq OWNER TO postgres;

--
-- TOC entry 5329 (class 0 OID 0)
-- Dependencies: 255
-- Name: learning_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.learning_logs_id_seq OWNED BY public.learning_logs.id;


--
-- TOC entry 256 (class 1259 OID 17796)
-- Name: learning_objectives; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.learning_objectives (
    id bigint NOT NULL,
    semester_id bigint NOT NULL,
    description text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.learning_objectives OWNER TO postgres;

--
-- TOC entry 5330 (class 0 OID 0)
-- Dependencies: 256
-- Name: TABLE learning_objectives; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.learning_objectives IS 'Objetivo de aprendizaje';


--
-- TOC entry 257 (class 1259 OID 17804)
-- Name: learning_objectives_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.learning_objectives_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.learning_objectives_id_seq OWNER TO postgres;

--
-- TOC entry 5331 (class 0 OID 0)
-- Dependencies: 257
-- Name: learning_objectives_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.learning_objectives_id_seq OWNED BY public.learning_objectives.id;


--
-- TOC entry 258 (class 1259 OID 17805)
-- Name: learning_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.learning_results (
    id bigint NOT NULL,
    internship_id bigint NOT NULL,
    learning_objective_id bigint,
    expected_achievement_id bigint,
    week_id bigint,
    result text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.learning_results OWNER TO postgres;

--
-- TOC entry 5332 (class 0 OID 0)
-- Dependencies: 258
-- Name: TABLE learning_results; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.learning_results IS 'Resultado de aprendizaje';


--
-- TOC entry 259 (class 1259 OID 17813)
-- Name: learning_results_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.learning_results_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.learning_results_id_seq OWNER TO postgres;

--
-- TOC entry 5333 (class 0 OID 0)
-- Dependencies: 259
-- Name: learning_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.learning_results_id_seq OWNED BY public.learning_results.id;


--
-- TOC entry 260 (class 1259 OID 17814)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 261 (class 1259 OID 17820)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- TOC entry 5334 (class 0 OID 0)
-- Dependencies: 261
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 262 (class 1259 OID 17821)
-- Name: parameters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parameters (
    id bigint NOT NULL,
    key character varying(255) NOT NULL,
    value text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.parameters OWNER TO postgres;

--
-- TOC entry 263 (class 1259 OID 17828)
-- Name: parameters_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.parameters_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.parameters_id_seq OWNER TO postgres;

--
-- TOC entry 5335 (class 0 OID 0)
-- Dependencies: 263
-- Name: parameters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.parameters_id_seq OWNED BY public.parameters.id;


--
-- TOC entry 264 (class 1259 OID 17829)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- TOC entry 265 (class 1259 OID 17836)
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name text NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO postgres;

--
-- TOC entry 266 (class 1259 OID 17846)
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO postgres;

--
-- TOC entry 5336 (class 0 OID 0)
-- Dependencies: 266
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- TOC entry 267 (class 1259 OID 17847)
-- Name: personal_datas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_datas (
    id bigint NOT NULL,
    curriculum_id bigint NOT NULL,
    address character varying(255),
    birthdate character varying(255),
    nationality character varying(255),
    emergency_contact_name character varying(255),
    emergency_contact_phone character varying(255),
    blood_type character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_datas OWNER TO postgres;

--
-- TOC entry 268 (class 1259 OID 17854)
-- Name: personal_datas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_datas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_datas_id_seq OWNER TO postgres;

--
-- TOC entry 5337 (class 0 OID 0)
-- Dependencies: 268
-- Name: personal_datas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_datas_id_seq OWNED BY public.personal_datas.id;


--
-- TOC entry 285 (class 1259 OID 18201)
-- Name: personal_details; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_details (
    id integer NOT NULL,
    full_name character varying(150) NOT NULL,
    marital_status character varying(50) NOT NULL,
    phone_number character varying(20) NOT NULL,
    address text NOT NULL,
    institutional_email character varying(100) NOT NULL,
    curriculum_id bigint
);


ALTER TABLE public.personal_details OWNER TO postgres;

--
-- TOC entry 284 (class 1259 OID 18200)
-- Name: personal_details_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_details_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_details_id_seq OWNER TO postgres;

--
-- TOC entry 5338 (class 0 OID 0)
-- Dependencies: 284
-- Name: personal_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_details_id_seq OWNED BY public.personal_details.id;


--
-- TOC entry 269 (class 1259 OID 17855)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    deleted_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 270 (class 1259 OID 17860)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- TOC entry 5339 (class 0 OID 0)
-- Dependencies: 270
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 271 (class 1259 OID 17861)
-- Name: rotation_plans; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rotation_plans (
    id bigint NOT NULL,
    internship_id bigint NOT NULL,
    department character varying(255) NOT NULL,
    activities text NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.rotation_plans OWNER TO postgres;

--
-- TOC entry 272 (class 1259 OID 17872)
-- Name: rotation_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rotation_plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rotation_plans_id_seq OWNER TO postgres;

--
-- TOC entry 5340 (class 0 OID 0)
-- Dependencies: 272
-- Name: rotation_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rotation_plans_id_seq OWNED BY public.rotation_plans.id;


--
-- TOC entry 273 (class 1259 OID 17873)
-- Name: semesters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.semesters (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    level integer NOT NULL,
    required_hours integer NOT NULL,
    structural_core character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.semesters OWNER TO postgres;

--
-- TOC entry 274 (class 1259 OID 17883)
-- Name: semesters_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.semesters_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.semesters_id_seq OWNER TO postgres;

--
-- TOC entry 5341 (class 0 OID 0)
-- Dependencies: 274
-- Name: semesters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.semesters_id_seq OWNED BY public.semesters.id;


--
-- TOC entry 275 (class 1259 OID 17884)
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- TOC entry 276 (class 1259 OID 17892)
-- Name: training_plans; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.training_plans (
    id bigint NOT NULL,
    internship_id bigint NOT NULL,
    objectives text NOT NULL,
    competencies text NOT NULL,
    activities text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.training_plans OWNER TO postgres;

--
-- TOC entry 277 (class 1259 OID 17902)
-- Name: training_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.training_plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.training_plans_id_seq OWNER TO postgres;

--
-- TOC entry 5342 (class 0 OID 0)
-- Dependencies: 277
-- Name: training_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.training_plans_id_seq OWNED BY public.training_plans.id;


--
-- TOC entry 278 (class 1259 OID 17903)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    names character varying(255) NOT NULL,
    lastnames character varying(255) NOT NULL,
    cedula character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    phone character varying(255),
    role_id bigint NOT NULL,
    active boolean DEFAULT true NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 279 (class 1259 OID 17917)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5343 (class 0 OID 0)
-- Dependencies: 279
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 280 (class 1259 OID 17918)
-- Name: weeks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.weeks (
    id bigint NOT NULL,
    internship_id bigint NOT NULL,
    week_number integer NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.weeks OWNER TO postgres;

--
-- TOC entry 281 (class 1259 OID 17926)
-- Name: weeks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.weeks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.weeks_id_seq OWNER TO postgres;

--
-- TOC entry 5344 (class 0 OID 0)
-- Dependencies: 281
-- Name: weeks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.weeks_id_seq OWNED BY public.weeks.id;


--
-- TOC entry 282 (class 1259 OID 17927)
-- Name: work_experiences; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.work_experiences (
    id bigint NOT NULL,
    curriculum_id bigint NOT NULL,
    company character varying(255) NOT NULL,
    "position" character varying(255) NOT NULL,
    start_date character varying(4) NOT NULL,
    end_date character varying(4),
    description text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.work_experiences OWNER TO postgres;

--
-- TOC entry 283 (class 1259 OID 17937)
-- Name: work_experiences_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.work_experiences_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.work_experiences_id_seq OWNER TO postgres;

--
-- TOC entry 5345 (class 0 OID 0)
-- Dependencies: 283
-- Name: work_experiences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.work_experiences_id_seq OWNED BY public.work_experiences.id;


--
-- TOC entry 4925 (class 2604 OID 17938)
-- Name: academic_datas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_datas ALTER COLUMN id SET DEFAULT nextval('public.academic_datas_id_seq'::regclass);


--
-- TOC entry 4926 (class 2604 OID 17939)
-- Name: academic_periods id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_periods ALTER COLUMN id SET DEFAULT nextval('public.academic_periods_id_seq'::regclass);


--
-- TOC entry 4927 (class 2604 OID 17940)
-- Name: aditional_informations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aditional_informations ALTER COLUMN id SET DEFAULT nextval('public.aditional_informations_id_seq'::regclass);


--
-- TOC entry 4928 (class 2604 OID 17941)
-- Name: attendance_records id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance_records ALTER COLUMN id SET DEFAULT nextval('public.attendance_records_id_seq'::regclass);


--
-- TOC entry 4929 (class 2604 OID 17942)
-- Name: careers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.careers ALTER COLUMN id SET DEFAULT nextval('public.careers_id_seq'::regclass);


--
-- TOC entry 4930 (class 2604 OID 17943)
-- Name: companies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.companies ALTER COLUMN id SET DEFAULT nextval('public.companies_id_seq'::regclass);


--
-- TOC entry 4931 (class 2604 OID 17944)
-- Name: curriculums id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.curriculums ALTER COLUMN id SET DEFAULT nextval('public.curriculums_id_seq'::regclass);


--
-- TOC entry 4932 (class 2604 OID 17945)
-- Name: document_headers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.document_headers ALTER COLUMN id SET DEFAULT nextval('public.document_headers_id_seq'::regclass);


--
-- TOC entry 4933 (class 2604 OID 17946)
-- Name: dual_practices id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dual_practices ALTER COLUMN id SET DEFAULT nextval('public.dual_practices_id_seq'::regclass);


--
-- TOC entry 4934 (class 2604 OID 17947)
-- Name: evaluation_details id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_details ALTER COLUMN id SET DEFAULT nextval('public.evaluation_details_id_seq'::regclass);


--
-- TOC entry 4935 (class 2604 OID 17948)
-- Name: evaluations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluations ALTER COLUMN id SET DEFAULT nextval('public.evaluations_id_seq'::regclass);


--
-- TOC entry 4936 (class 2604 OID 17949)
-- Name: expected_achievements id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.expected_achievements ALTER COLUMN id SET DEFAULT nextval('public.expected_achievements_id_seq'::regclass);


--
-- TOC entry 4937 (class 2604 OID 17950)
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 4939 (class 2604 OID 17951)
-- Name: generated_documents id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generated_documents ALTER COLUMN id SET DEFAULT nextval('public.generated_documents_id_seq'::regclass);


--
-- TOC entry 4941 (class 2604 OID 17952)
-- Name: internships id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internships ALTER COLUMN id SET DEFAULT nextval('public.internships_id_seq'::regclass);


--
-- TOC entry 4942 (class 2604 OID 17953)
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 4943 (class 2604 OID 17954)
-- Name: learning_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_logs ALTER COLUMN id SET DEFAULT nextval('public.learning_logs_id_seq'::regclass);


--
-- TOC entry 4944 (class 2604 OID 17955)
-- Name: learning_objectives id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_objectives ALTER COLUMN id SET DEFAULT nextval('public.learning_objectives_id_seq'::regclass);


--
-- TOC entry 4945 (class 2604 OID 17956)
-- Name: learning_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_results ALTER COLUMN id SET DEFAULT nextval('public.learning_results_id_seq'::regclass);


--
-- TOC entry 4946 (class 2604 OID 17957)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4947 (class 2604 OID 17958)
-- Name: parameters id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parameters ALTER COLUMN id SET DEFAULT nextval('public.parameters_id_seq'::regclass);


--
-- TOC entry 4948 (class 2604 OID 17959)
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- TOC entry 4949 (class 2604 OID 17960)
-- Name: personal_datas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_datas ALTER COLUMN id SET DEFAULT nextval('public.personal_datas_id_seq'::regclass);


--
-- TOC entry 4958 (class 2604 OID 18204)
-- Name: personal_details id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_details ALTER COLUMN id SET DEFAULT nextval('public.personal_details_id_seq'::regclass);


--
-- TOC entry 4950 (class 2604 OID 17961)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 4951 (class 2604 OID 17962)
-- Name: rotation_plans id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rotation_plans ALTER COLUMN id SET DEFAULT nextval('public.rotation_plans_id_seq'::regclass);


--
-- TOC entry 4952 (class 2604 OID 17963)
-- Name: semesters id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.semesters ALTER COLUMN id SET DEFAULT nextval('public.semesters_id_seq'::regclass);


--
-- TOC entry 4953 (class 2604 OID 17964)
-- Name: training_plans id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.training_plans ALTER COLUMN id SET DEFAULT nextval('public.training_plans_id_seq'::regclass);


--
-- TOC entry 4954 (class 2604 OID 17965)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4956 (class 2604 OID 17966)
-- Name: weeks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.weeks ALTER COLUMN id SET DEFAULT nextval('public.weeks_id_seq'::regclass);


--
-- TOC entry 4957 (class 2604 OID 17967)
-- Name: work_experiences id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_experiences ALTER COLUMN id SET DEFAULT nextval('public.work_experiences_id_seq'::regclass);


--
-- TOC entry 5231 (class 0 OID 17586)
-- Dependencies: 219
-- Data for Name: academic_datas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.academic_datas (id, curriculum_id, institution, qualification, created_at, updated_at, year, final_grade, start_date, end_date) FROM stdin;
31	21	PruebaFin	PruebaFin	2026-06-12 10:41:22	2026-06-12 10:41:22	\N	\N	2021	9
\.


--
-- TOC entry 5233 (class 0 OID 17597)
-- Dependencies: 221
-- Data for Name: academic_periods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.academic_periods (id, name, start_date, end_date, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5235 (class 0 OID 17605)
-- Dependencies: 223
-- Data for Name: aditional_informations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.aditional_informations (id, curriculum_id, date, institution, achievement, detail, created_at, updated_at) FROM stdin;
22	21	2021	PruebaFin	PruebaFin	PruebaFin	2026-06-12 10:41:22	2026-06-12 10:41:22
\.


--
-- TOC entry 5237 (class 0 OID 17617)
-- Dependencies: 225
-- Data for Name: attendance_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendance_records (id, internship_id, date, entry_time, exit_time, lunch_time_start, lunch_time_end, total_hours, observations, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5239 (class 0 OID 17631)
-- Dependencies: 227
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache (key, value, expiration) FROM stdin;
\.


--
-- TOC entry 5240 (class 0 OID 17639)
-- Dependencies: 228
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- TOC entry 5241 (class 0 OID 17647)
-- Dependencies: 229
-- Data for Name: careers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.careers (id, name, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5243 (class 0 OID 17653)
-- Dependencies: 231
-- Data for Name: companies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.companies (id, name, ruc, address, phone, email, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5245 (class 0 OID 17663)
-- Dependencies: 233
-- Data for Name: curriculums; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.curriculums (id, user_id, created_at, updated_at) FROM stdin;
21	3	2026-06-12 09:43:52	2026-06-12 09:43:52
\.


--
-- TOC entry 5247 (class 0 OID 17669)
-- Dependencies: 235
-- Data for Name: document_headers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.document_headers (id, code, name, title, macro_process, process, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5249 (class 0 OID 17678)
-- Dependencies: 237
-- Data for Name: dual_practices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dual_practices (id, date, institution, learning_position, activities, created_at, updated_at, curriculum_id) FROM stdin;
22	2021	PruebaFin	PruebaFin	PruebaFin	2026-06-12 10:41:22	2026-06-12 10:41:22	21
\.


--
-- TOC entry 5251 (class 0 OID 17689)
-- Dependencies: 239
-- Data for Name: evaluation_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.evaluation_details (id, evaluation_id, type, name, sub_type, score, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5253 (class 0 OID 17701)
-- Dependencies: 241
-- Data for Name: evaluations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.evaluations (id, internship_id, company_score, institution_score, final_score, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5255 (class 0 OID 17707)
-- Dependencies: 243
-- Data for Name: expected_achievements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.expected_achievements (id, semester_id, description, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5257 (class 0 OID 17716)
-- Dependencies: 245
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- TOC entry 5259 (class 0 OID 17730)
-- Dependencies: 247
-- Data for Name: generated_documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.generated_documents (id, internship_id, type, generated_by, file_path, generated_at, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5261 (class 0 OID 17742)
-- Dependencies: 249
-- Data for Name: internships; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.internships (id, student_id, teacher_id, tutor_id, company_id, career_id, academic_period_id, internship_objective, start_date, end_date, status, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5263 (class 0 OID 17759)
-- Dependencies: 251
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- TOC entry 5264 (class 0 OID 17771)
-- Dependencies: 252
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- TOC entry 5266 (class 0 OID 17783)
-- Dependencies: 254
-- Data for Name: learning_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.learning_logs (id, internship_id, week, date, department, activities, learned, observations, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5268 (class 0 OID 17796)
-- Dependencies: 256
-- Data for Name: learning_objectives; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.learning_objectives (id, semester_id, description, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5270 (class 0 OID 17805)
-- Dependencies: 258
-- Data for Name: learning_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.learning_results (id, internship_id, learning_objective_id, expected_achievement_id, week_id, result, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5272 (class 0 OID 17814)
-- Dependencies: 260
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000001_create_cache_table	1
2	0001_01_01_000002_create_jobs_table	1
3	2026_05_24_180000_create_roles_table	1
4	2026_05_24_182737_create_careers_table	1
5	2026_05_24_182813_create_academic_periods_table	1
6	2026_05_24_183000_create_users_table	1
7	2026_05_24_183023_create_companies_table	1
8	2026_05_24_183108_create_internships_table	1
9	2026_05_24_183154_create_attendance_records_table	1
10	2026_05_24_183219_create_learning_logs_table	1
11	2026_05_24_183243_create_evaluations_table	1
12	2026_05_24_183306_create_training_plans_table	1
13	2026_05_24_183332_create_rotation_plans_table	1
14	2026_05_24_183351_create_generated_documents_table	1
15	2026_05_31_002344_create_semesters_table	1
16	2026_05_31_002426_create_expected_achievements_table	1
17	2026_05_31_002459_create_learning_objectives_table	1
18	2026_05_31_003247_create_weeks_table	1
19	2026_05_31_003248_create_learning_results_table	1
20	2026_05_31_003352_create_evaluation_details_table	1
21	2026_05_31_003548_create_parameters_table	1
22	2026_05_31_003617_create_document_headers_table	1
23	2026_05_31_003718_create_curriculums_table	1
24	2026_05_31_003719_create_personal_datas_table	1
25	2026_05_31_003751_create_academic_datas_table	1
26	2026_05_31_003828_create_work_experiences_table	1
27	2026_06_06_011844_create_aditional_informations_table	1
28	2026_06_07_152633_create_personal_access_tokens_table	1
29	2026_06_09_234530_create_dual_practices_table	1
\.


--
-- TOC entry 5274 (class 0 OID 17821)
-- Dependencies: 262
-- Data for Name: parameters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.parameters (id, key, value, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5276 (class 0 OID 17829)
-- Dependencies: 264
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- TOC entry 5277 (class 0 OID 17836)
-- Dependencies: 265
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5279 (class 0 OID 17847)
-- Dependencies: 267
-- Data for Name: personal_datas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_datas (id, curriculum_id, address, birthdate, nationality, emergency_contact_name, emergency_contact_phone, blood_type, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5297 (class 0 OID 18201)
-- Dependencies: 285
-- Data for Name: personal_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_details (id, full_name, marital_status, phone_number, address, institutional_email, curriculum_id) FROM stdin;
1	André Villamarín	Soltero	0987654321	Av. América y Universitaria, Quito	avillamarin@yavirac.edu.ec	\N
3	Ana Rodríguez	casado	0987654321	Av. Amazonas y Mariana de Jesús	arodriguez@yavirac.edu.ec	\N
2	Carlos Mendoza	Casado	0987654321	Centro Histórico, Calle Guayaquil	cmendoza@yavirac.edu.ec	\N
\.


--
-- TOC entry 5281 (class 0 OID 17855)
-- Dependencies: 269
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id, name, deleted_at, created_at, updated_at) FROM stdin;
1	Administrador	\N	2026-06-12 09:33:06	2026-06-12 09:33:06
\.


--
-- TOC entry 5283 (class 0 OID 17861)
-- Dependencies: 271
-- Data for Name: rotation_plans; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rotation_plans (id, internship_id, department, activities, start_date, end_date, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5285 (class 0 OID 17873)
-- Dependencies: 273
-- Data for Name: semesters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.semesters (id, name, level, required_hours, structural_core, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5287 (class 0 OID 17884)
-- Dependencies: 275
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
\.


--
-- TOC entry 5288 (class 0 OID 17892)
-- Dependencies: 276
-- Data for Name: training_plans; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.training_plans (id, internship_id, objectives, competencies, activities, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5290 (class 0 OID 17903)
-- Dependencies: 278
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, names, lastnames, cedula, email, password, phone, role_id, active, remember_token, created_at, updated_at) FROM stdin;
3	Usuario	Prueba	1234567890	prueba@correo.com	clave123	0999999999	1	t	\N	2026-06-12 09:33:06	2026-06-12 09:33:06
\.


--
-- TOC entry 5292 (class 0 OID 17918)
-- Dependencies: 280
-- Data for Name: weeks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.weeks (id, internship_id, week_number, start_date, end_date, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5294 (class 0 OID 17927)
-- Dependencies: 282
-- Data for Name: work_experiences; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.work_experiences (id, curriculum_id, company, "position", start_date, end_date, description, created_at, updated_at) FROM stdin;
27	21	PruebaFin	PruebaFin	2021		PruebaFin	2026-06-12 10:41:22	2026-06-12 10:41:22
\.


--
-- TOC entry 5346 (class 0 OID 0)
-- Dependencies: 220
-- Name: academic_datas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_datas_id_seq', 31, true);


--
-- TOC entry 5347 (class 0 OID 0)
-- Dependencies: 222
-- Name: academic_periods_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_periods_id_seq', 1, false);


--
-- TOC entry 5348 (class 0 OID 0)
-- Dependencies: 224
-- Name: aditional_informations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.aditional_informations_id_seq', 22, true);


--
-- TOC entry 5349 (class 0 OID 0)
-- Dependencies: 226
-- Name: attendance_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_records_id_seq', 1, false);


--
-- TOC entry 5350 (class 0 OID 0)
-- Dependencies: 230
-- Name: careers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.careers_id_seq', 1, false);


--
-- TOC entry 5351 (class 0 OID 0)
-- Dependencies: 232
-- Name: companies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.companies_id_seq', 1, false);


--
-- TOC entry 5352 (class 0 OID 0)
-- Dependencies: 234
-- Name: curriculums_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.curriculums_id_seq', 27, true);


--
-- TOC entry 5353 (class 0 OID 0)
-- Dependencies: 236
-- Name: document_headers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.document_headers_id_seq', 1, false);


--
-- TOC entry 5354 (class 0 OID 0)
-- Dependencies: 238
-- Name: dual_practices_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dual_practices_id_seq', 22, true);


--
-- TOC entry 5355 (class 0 OID 0)
-- Dependencies: 240
-- Name: evaluation_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.evaluation_details_id_seq', 1, false);


--
-- TOC entry 5356 (class 0 OID 0)
-- Dependencies: 242
-- Name: evaluations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.evaluations_id_seq', 1, false);


--
-- TOC entry 5357 (class 0 OID 0)
-- Dependencies: 244
-- Name: expected_achievements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.expected_achievements_id_seq', 1, false);


--
-- TOC entry 5358 (class 0 OID 0)
-- Dependencies: 246
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- TOC entry 5359 (class 0 OID 0)
-- Dependencies: 248
-- Name: generated_documents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.generated_documents_id_seq', 1, false);


--
-- TOC entry 5360 (class 0 OID 0)
-- Dependencies: 250
-- Name: internships_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.internships_id_seq', 1, false);


--
-- TOC entry 5361 (class 0 OID 0)
-- Dependencies: 253
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- TOC entry 5362 (class 0 OID 0)
-- Dependencies: 255
-- Name: learning_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.learning_logs_id_seq', 1, false);


--
-- TOC entry 5363 (class 0 OID 0)
-- Dependencies: 257
-- Name: learning_objectives_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.learning_objectives_id_seq', 1, false);


--
-- TOC entry 5364 (class 0 OID 0)
-- Dependencies: 259
-- Name: learning_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.learning_results_id_seq', 1, false);


--
-- TOC entry 5365 (class 0 OID 0)
-- Dependencies: 261
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 29, true);


--
-- TOC entry 5366 (class 0 OID 0)
-- Dependencies: 263
-- Name: parameters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.parameters_id_seq', 1, false);


--
-- TOC entry 5367 (class 0 OID 0)
-- Dependencies: 266
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 1, false);


--
-- TOC entry 5368 (class 0 OID 0)
-- Dependencies: 268
-- Name: personal_datas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_datas_id_seq', 1, false);


--
-- TOC entry 5369 (class 0 OID 0)
-- Dependencies: 284
-- Name: personal_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_details_id_seq', 4, true);


--
-- TOC entry 5370 (class 0 OID 0)
-- Dependencies: 270
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 1, false);


--
-- TOC entry 5371 (class 0 OID 0)
-- Dependencies: 272
-- Name: rotation_plans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rotation_plans_id_seq', 1, false);


--
-- TOC entry 5372 (class 0 OID 0)
-- Dependencies: 274
-- Name: semesters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.semesters_id_seq', 1, false);


--
-- TOC entry 5373 (class 0 OID 0)
-- Dependencies: 277
-- Name: training_plans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.training_plans_id_seq', 1, false);


--
-- TOC entry 5374 (class 0 OID 0)
-- Dependencies: 279
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 1, false);


--
-- TOC entry 5375 (class 0 OID 0)
-- Dependencies: 281
-- Name: weeks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.weeks_id_seq', 1, false);


--
-- TOC entry 5376 (class 0 OID 0)
-- Dependencies: 283
-- Name: work_experiences_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.work_experiences_id_seq', 27, true);


--
-- TOC entry 4960 (class 2606 OID 17969)
-- Name: academic_datas academic_datas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_datas
    ADD CONSTRAINT academic_datas_pkey PRIMARY KEY (id);


--
-- TOC entry 4962 (class 2606 OID 17971)
-- Name: academic_periods academic_periods_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_periods
    ADD CONSTRAINT academic_periods_pkey PRIMARY KEY (id);


--
-- TOC entry 4964 (class 2606 OID 17973)
-- Name: aditional_informations aditional_informations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aditional_informations
    ADD CONSTRAINT aditional_informations_pkey PRIMARY KEY (id);


--
-- TOC entry 4966 (class 2606 OID 17975)
-- Name: attendance_records attendance_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance_records
    ADD CONSTRAINT attendance_records_pkey PRIMARY KEY (id);


--
-- TOC entry 4972 (class 2606 OID 17977)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 4969 (class 2606 OID 17979)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 4974 (class 2606 OID 17981)
-- Name: careers careers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.careers
    ADD CONSTRAINT careers_pkey PRIMARY KEY (id);


--
-- TOC entry 4976 (class 2606 OID 17983)
-- Name: companies companies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.companies
    ADD CONSTRAINT companies_pkey PRIMARY KEY (id);


--
-- TOC entry 4978 (class 2606 OID 17985)
-- Name: companies companies_ruc_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.companies
    ADD CONSTRAINT companies_ruc_unique UNIQUE (ruc);


--
-- TOC entry 4980 (class 2606 OID 17987)
-- Name: curriculums curriculums_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.curriculums
    ADD CONSTRAINT curriculums_pkey PRIMARY KEY (id);


--
-- TOC entry 4982 (class 2606 OID 17989)
-- Name: document_headers document_headers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.document_headers
    ADD CONSTRAINT document_headers_pkey PRIMARY KEY (id);


--
-- TOC entry 4984 (class 2606 OID 17991)
-- Name: dual_practices dual_practices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dual_practices
    ADD CONSTRAINT dual_practices_pkey PRIMARY KEY (id);


--
-- TOC entry 4986 (class 2606 OID 17993)
-- Name: evaluation_details evaluation_details_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_details
    ADD CONSTRAINT evaluation_details_pkey PRIMARY KEY (id);


--
-- TOC entry 4988 (class 2606 OID 17995)
-- Name: evaluations evaluations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluations
    ADD CONSTRAINT evaluations_pkey PRIMARY KEY (id);


--
-- TOC entry 4990 (class 2606 OID 17997)
-- Name: expected_achievements expected_achievements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.expected_achievements
    ADD CONSTRAINT expected_achievements_pkey PRIMARY KEY (id);


--
-- TOC entry 4993 (class 2606 OID 17999)
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 4995 (class 2606 OID 18001)
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 4997 (class 2606 OID 18003)
-- Name: generated_documents generated_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generated_documents
    ADD CONSTRAINT generated_documents_pkey PRIMARY KEY (id);


--
-- TOC entry 4999 (class 2606 OID 18005)
-- Name: internships internships_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internships
    ADD CONSTRAINT internships_pkey PRIMARY KEY (id);


--
-- TOC entry 5001 (class 2606 OID 18007)
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- TOC entry 5003 (class 2606 OID 18009)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 5006 (class 2606 OID 18011)
-- Name: learning_logs learning_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_logs
    ADD CONSTRAINT learning_logs_pkey PRIMARY KEY (id);


--
-- TOC entry 5008 (class 2606 OID 18013)
-- Name: learning_objectives learning_objectives_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_objectives
    ADD CONSTRAINT learning_objectives_pkey PRIMARY KEY (id);


--
-- TOC entry 5010 (class 2606 OID 18015)
-- Name: learning_results learning_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_results
    ADD CONSTRAINT learning_results_pkey PRIMARY KEY (id);


--
-- TOC entry 5012 (class 2606 OID 18017)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 5014 (class 2606 OID 18019)
-- Name: parameters parameters_key_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parameters
    ADD CONSTRAINT parameters_key_unique UNIQUE (key);


--
-- TOC entry 5016 (class 2606 OID 18021)
-- Name: parameters parameters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parameters
    ADD CONSTRAINT parameters_pkey PRIMARY KEY (id);


--
-- TOC entry 5018 (class 2606 OID 18023)
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- TOC entry 5021 (class 2606 OID 18025)
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 5023 (class 2606 OID 18027)
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- TOC entry 5026 (class 2606 OID 18029)
-- Name: personal_datas personal_datas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_datas
    ADD CONSTRAINT personal_datas_pkey PRIMARY KEY (id);


--
-- TOC entry 5051 (class 2606 OID 18216)
-- Name: personal_details personal_details_institutional_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_details
    ADD CONSTRAINT personal_details_institutional_email_key UNIQUE (institutional_email);


--
-- TOC entry 5053 (class 2606 OID 18214)
-- Name: personal_details personal_details_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_details
    ADD CONSTRAINT personal_details_pkey PRIMARY KEY (id);


--
-- TOC entry 5028 (class 2606 OID 18031)
-- Name: roles roles_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_unique UNIQUE (name);


--
-- TOC entry 5030 (class 2606 OID 18033)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 5032 (class 2606 OID 18035)
-- Name: rotation_plans rotation_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rotation_plans
    ADD CONSTRAINT rotation_plans_pkey PRIMARY KEY (id);


--
-- TOC entry 5034 (class 2606 OID 18037)
-- Name: semesters semesters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.semesters
    ADD CONSTRAINT semesters_pkey PRIMARY KEY (id);


--
-- TOC entry 5037 (class 2606 OID 18039)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 5039 (class 2606 OID 18041)
-- Name: training_plans training_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.training_plans
    ADD CONSTRAINT training_plans_pkey PRIMARY KEY (id);


--
-- TOC entry 5041 (class 2606 OID 18043)
-- Name: users users_cedula_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_cedula_unique UNIQUE (cedula);


--
-- TOC entry 5043 (class 2606 OID 18045)
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- TOC entry 5045 (class 2606 OID 18047)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 5047 (class 2606 OID 18049)
-- Name: weeks weeks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.weeks
    ADD CONSTRAINT weeks_pkey PRIMARY KEY (id);


--
-- TOC entry 5049 (class 2606 OID 18051)
-- Name: work_experiences work_experiences_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_experiences
    ADD CONSTRAINT work_experiences_pkey PRIMARY KEY (id);


--
-- TOC entry 4967 (class 1259 OID 18052)
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- TOC entry 4970 (class 1259 OID 18053)
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- TOC entry 4991 (class 1259 OID 18054)
-- Name: failed_jobs_connection_queue_failed_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);


--
-- TOC entry 5004 (class 1259 OID 18055)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 5019 (class 1259 OID 18056)
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- TOC entry 5024 (class 1259 OID 18057)
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- TOC entry 5035 (class 1259 OID 18058)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 5078 (class 2606 OID 18059)
-- Name: sessions 1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT "1" FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 5054 (class 2606 OID 18064)
-- Name: academic_datas academic_datas_curriculum_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_datas
    ADD CONSTRAINT academic_datas_curriculum_id_foreign FOREIGN KEY (curriculum_id) REFERENCES public.curriculums(id) ON DELETE CASCADE;


--
-- TOC entry 5055 (class 2606 OID 18069)
-- Name: aditional_informations aditional_informations_curriculum_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aditional_informations
    ADD CONSTRAINT aditional_informations_curriculum_id_foreign FOREIGN KEY (curriculum_id) REFERENCES public.curriculums(id) ON DELETE CASCADE;


--
-- TOC entry 5056 (class 2606 OID 18074)
-- Name: attendance_records attendance_records_internship_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance_records
    ADD CONSTRAINT attendance_records_internship_id_foreign FOREIGN KEY (internship_id) REFERENCES public.internships(id) ON DELETE CASCADE;


--
-- TOC entry 5057 (class 2606 OID 18079)
-- Name: curriculums curriculums_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.curriculums
    ADD CONSTRAINT curriculums_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 5058 (class 2606 OID 18217)
-- Name: dual_practices dual_practices_curriculum_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dual_practices
    ADD CONSTRAINT dual_practices_curriculum_id_fkey FOREIGN KEY (curriculum_id) REFERENCES public.curriculums(id);


--
-- TOC entry 5059 (class 2606 OID 18084)
-- Name: evaluation_details evaluation_details_evaluation_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_details
    ADD CONSTRAINT evaluation_details_evaluation_id_foreign FOREIGN KEY (evaluation_id) REFERENCES public.evaluations(id) ON DELETE CASCADE;


--
-- TOC entry 5060 (class 2606 OID 18089)
-- Name: evaluations evaluations_internship_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluations
    ADD CONSTRAINT evaluations_internship_id_foreign FOREIGN KEY (internship_id) REFERENCES public.internships(id);


--
-- TOC entry 5061 (class 2606 OID 18094)
-- Name: expected_achievements expected_achievements_semester_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.expected_achievements
    ADD CONSTRAINT expected_achievements_semester_id_foreign FOREIGN KEY (semester_id) REFERENCES public.semesters(id) ON DELETE CASCADE;


--
-- TOC entry 5062 (class 2606 OID 18099)
-- Name: generated_documents generated_documents_generated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generated_documents
    ADD CONSTRAINT generated_documents_generated_by_foreign FOREIGN KEY (generated_by) REFERENCES public.users(id);


--
-- TOC entry 5063 (class 2606 OID 18104)
-- Name: generated_documents generated_documents_internship_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generated_documents
    ADD CONSTRAINT generated_documents_internship_id_foreign FOREIGN KEY (internship_id) REFERENCES public.internships(id) ON DELETE CASCADE;


--
-- TOC entry 5064 (class 2606 OID 18109)
-- Name: internships internships_academic_period_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internships
    ADD CONSTRAINT internships_academic_period_id_foreign FOREIGN KEY (academic_period_id) REFERENCES public.academic_periods(id) ON DELETE CASCADE;


--
-- TOC entry 5065 (class 2606 OID 18114)
-- Name: internships internships_career_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internships
    ADD CONSTRAINT internships_career_id_foreign FOREIGN KEY (career_id) REFERENCES public.careers(id) ON DELETE CASCADE;


--
-- TOC entry 5066 (class 2606 OID 18119)
-- Name: internships internships_company_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internships
    ADD CONSTRAINT internships_company_id_foreign FOREIGN KEY (company_id) REFERENCES public.companies(id) ON DELETE CASCADE;


--
-- TOC entry 5067 (class 2606 OID 18124)
-- Name: internships internships_student_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internships
    ADD CONSTRAINT internships_student_id_foreign FOREIGN KEY (student_id) REFERENCES public.users(id);


--
-- TOC entry 5068 (class 2606 OID 18129)
-- Name: internships internships_teacher_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internships
    ADD CONSTRAINT internships_teacher_id_foreign FOREIGN KEY (teacher_id) REFERENCES public.users(id);


--
-- TOC entry 5069 (class 2606 OID 18134)
-- Name: internships internships_tutor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internships
    ADD CONSTRAINT internships_tutor_id_foreign FOREIGN KEY (tutor_id) REFERENCES public.users(id);


--
-- TOC entry 5070 (class 2606 OID 18139)
-- Name: learning_logs learning_logs_internship_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_logs
    ADD CONSTRAINT learning_logs_internship_id_foreign FOREIGN KEY (internship_id) REFERENCES public.internships(id) ON DELETE CASCADE;


--
-- TOC entry 5071 (class 2606 OID 18144)
-- Name: learning_objectives learning_objectives_semester_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_objectives
    ADD CONSTRAINT learning_objectives_semester_id_foreign FOREIGN KEY (semester_id) REFERENCES public.semesters(id) ON DELETE CASCADE;


--
-- TOC entry 5072 (class 2606 OID 18149)
-- Name: learning_results learning_results_expected_achievement_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_results
    ADD CONSTRAINT learning_results_expected_achievement_id_foreign FOREIGN KEY (expected_achievement_id) REFERENCES public.expected_achievements(id);


--
-- TOC entry 5073 (class 2606 OID 18154)
-- Name: learning_results learning_results_internship_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_results
    ADD CONSTRAINT learning_results_internship_id_foreign FOREIGN KEY (internship_id) REFERENCES public.internships(id) ON DELETE CASCADE;


--
-- TOC entry 5074 (class 2606 OID 18159)
-- Name: learning_results learning_results_learning_objective_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_results
    ADD CONSTRAINT learning_results_learning_objective_id_foreign FOREIGN KEY (learning_objective_id) REFERENCES public.learning_objectives(id);


--
-- TOC entry 5075 (class 2606 OID 18164)
-- Name: learning_results learning_results_week_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_results
    ADD CONSTRAINT learning_results_week_id_foreign FOREIGN KEY (week_id) REFERENCES public.weeks(id);


--
-- TOC entry 5076 (class 2606 OID 18169)
-- Name: personal_datas personal_datas_curriculum_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_datas
    ADD CONSTRAINT personal_datas_curriculum_id_foreign FOREIGN KEY (curriculum_id) REFERENCES public.curriculums(id) ON DELETE CASCADE;


--
-- TOC entry 5083 (class 2606 OID 18222)
-- Name: personal_details personal_details_curriculum_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_details
    ADD CONSTRAINT personal_details_curriculum_id_fkey FOREIGN KEY (curriculum_id) REFERENCES public.curriculums(id);


--
-- TOC entry 5077 (class 2606 OID 18174)
-- Name: rotation_plans rotation_plans_internship_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rotation_plans
    ADD CONSTRAINT rotation_plans_internship_id_foreign FOREIGN KEY (internship_id) REFERENCES public.internships(id) ON DELETE CASCADE;


--
-- TOC entry 5079 (class 2606 OID 18179)
-- Name: training_plans training_plans_internship_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.training_plans
    ADD CONSTRAINT training_plans_internship_id_foreign FOREIGN KEY (internship_id) REFERENCES public.internships(id) ON DELETE CASCADE;


--
-- TOC entry 5080 (class 2606 OID 18184)
-- Name: users users_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE SET NULL;


--
-- TOC entry 5081 (class 2606 OID 18189)
-- Name: weeks weeks_internship_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.weeks
    ADD CONSTRAINT weeks_internship_id_foreign FOREIGN KEY (internship_id) REFERENCES public.internships(id) ON DELETE CASCADE;


--
-- TOC entry 5082 (class 2606 OID 18194)
-- Name: work_experiences work_experiences_curriculum_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_experiences
    ADD CONSTRAINT work_experiences_curriculum_id_foreign FOREIGN KEY (curriculum_id) REFERENCES public.curriculums(id) ON DELETE CASCADE;


-- Completed on 2026-06-12 10:57:51

--
-- PostgreSQL database dump complete
--

\unrestrict PnsOp0aPKxqMpcTjco2wGJ6Xw5KXq8bqhE9CfIrEPfAp9tow2ODClGzc27RoznP

