--
-- PostgreSQL database dump
--

\restrict 9bJoOxZBCYRwqrDCgWIFagXC82L1KU7S0HpuLoYNChmLbGnMASXrgHQwUPaahlV

-- Dumped from database version 16.10 (Ubuntu 16.10-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 17.6

-- Started on 2025-09-13 11:57:01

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

--
-- TOC entry 860 (class 1247 OID 32825)
-- Name: work_order_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.work_order_status AS ENUM (
    'pending',
    'in_progress',
    'completed',
    'cancelled'
);


ALTER TYPE public.work_order_status OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 227 (class 1259 OID 41158)
-- Name: appointment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.appointment (
    "ID" integer NOT NULL,
    appointment_date date NOT NULL,
    reason character varying(200),
    client_id integer NOT NULL,
    vehicle_id integer NOT NULL
);


ALTER TABLE public.appointment OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 41161)
-- Name: appointment_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."appointment_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."appointment_ID_seq" OWNER TO postgres;

--
-- TOC entry 3498 (class 0 OID 0)
-- Dependencies: 228
-- Name: appointment_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."appointment_ID_seq" OWNED BY public.appointment."ID";


--
-- TOC entry 217 (class 1259 OID 41108)
-- Name: client; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.client (
    "ID" integer NOT NULL,
    "name " character varying(100) NOT NULL,
    "phone " character varying(20) NOT NULL,
    email character varying(100) NOT NULL
);


ALTER TABLE public.client OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 41111)
-- Name: client_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."client_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."client_ID_seq" OWNER TO postgres;

--
-- TOC entry 3499 (class 0 OID 0)
-- Dependencies: 218
-- Name: client_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."client_ID_seq" OWNED BY public.client."ID";


--
-- TOC entry 216 (class 1259 OID 32932)
-- Name: insurer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.insurer (
    "ID" integer NOT NULL,
    name character varying(100) NOT NULL,
    policy character varying(50) NOT NULL,
    validity date NOT NULL
);


ALTER TABLE public.insurer OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 32931)
-- Name: insurer_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."insurer_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."insurer_ID_seq" OWNER TO postgres;

--
-- TOC entry 3500 (class 0 OID 0)
-- Dependencies: 215
-- Name: insurer_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."insurer_ID_seq" OWNED BY public.insurer."ID";


--
-- TOC entry 219 (class 1259 OID 41118)
-- Name: mechanic; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mechanic (
    "ID" integer NOT NULL,
    name character varying(100) NOT NULL,
    specialty character varying(100) NOT NULL
);


ALTER TABLE public.mechanic OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 41121)
-- Name: mechanic_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."mechanic_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."mechanic_ID_seq" OWNER TO postgres;

--
-- TOC entry 3501 (class 0 OID 0)
-- Dependencies: 220
-- Name: mechanic_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."mechanic_ID_seq" OWNED BY public.mechanic."ID";


--
-- TOC entry 233 (class 1259 OID 41188)
-- Name: order_part; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_part (
    order_id integer NOT NULL,
    "part_id " integer NOT NULL,
    quantity integer NOT NULL,
    subtotal numeric(10,2)
);


ALTER TABLE public.order_part OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 41168)
-- Name: order_service; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_service (
    "ID" integer NOT NULL,
    "service_id " integer NOT NULL,
    quantity integer NOT NULL,
    "subtotal " numeric(10,2)
);


ALTER TABLE public.order_service OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 41171)
-- Name: order_service_service_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_service_service_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_service_service_id_seq OWNER TO postgres;

--
-- TOC entry 3502 (class 0 OID 0)
-- Dependencies: 230
-- Name: order_service_service_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_service_service_id_seq OWNED BY public.order_service."ID";


--
-- TOC entry 225 (class 1259 OID 41148)
-- Name: part; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.part (
    "ID" integer NOT NULL,
    "description  " character varying(100) NOT NULL,
    unit_price numeric(10,2) NOT NULL
);


ALTER TABLE public.part OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 41151)
-- Name: part_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."part_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."part_ID_seq" OWNER TO postgres;

--
-- TOC entry 3503 (class 0 OID 0)
-- Dependencies: 226
-- Name: part_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."part_ID_seq" OWNED BY public.part."ID";


--
-- TOC entry 234 (class 1259 OID 41196)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    "ID" integer NOT NULL,
    "order_id  " integer NOT NULL,
    total_amount numeric(10,2) NOT NULL,
    payment_date date
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 41199)
-- Name: payment_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."payment_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."payment_ID_seq" OWNER TO postgres;

--
-- TOC entry 3504 (class 0 OID 0)
-- Dependencies: 235
-- Name: payment_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."payment_ID_seq" OWNED BY public.payment."ID";


--
-- TOC entry 223 (class 1259 OID 41138)
-- Name: service; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service (
    "ID" integer NOT NULL,
    description character varying(100) NOT NULL,
    "labor_cost " numeric(10,2) NOT NULL
);


ALTER TABLE public.service OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 41141)
-- Name: service_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."service_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."service_ID_seq" OWNER TO postgres;

--
-- TOC entry 3505 (class 0 OID 0)
-- Dependencies: 224
-- Name: service_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."service_ID_seq" OWNED BY public.service."ID";


--
-- TOC entry 221 (class 1259 OID 41128)
-- Name: vehicle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vehicle (
    "ID" integer NOT NULL,
    plate character varying(10) NOT NULL,
    "brand " character varying(50) NOT NULL,
    "model " character varying(50) NOT NULL,
    "client_id " integer NOT NULL,
    insurer_id integer NOT NULL
);


ALTER TABLE public.vehicle OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 41131)
-- Name: vehicle_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."vehicle_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."vehicle_ID_seq" OWNER TO postgres;

--
-- TOC entry 3506 (class 0 OID 0)
-- Dependencies: 222
-- Name: vehicle_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."vehicle_ID_seq" OWNED BY public.vehicle."ID";


--
-- TOC entry 231 (class 1259 OID 41178)
-- Name: work_order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.work_order (
    "ID" integer NOT NULL,
    work_date date NOT NULL,
    status character varying(20),
    vehicle_id integer NOT NULL,
    mechanic_id integer NOT NULL
);


ALTER TABLE public.work_order OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 41181)
-- Name: work_order_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."work_order_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."work_order_ID_seq" OWNER TO postgres;

--
-- TOC entry 3507 (class 0 OID 0)
-- Dependencies: 232
-- Name: work_order_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."work_order_ID_seq" OWNED BY public.work_order."ID";


--
-- TOC entry 3305 (class 2604 OID 41162)
-- Name: appointment ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment ALTER COLUMN "ID" SET DEFAULT nextval('public."appointment_ID_seq"'::regclass);


--
-- TOC entry 3300 (class 2604 OID 41112)
-- Name: client ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.client ALTER COLUMN "ID" SET DEFAULT nextval('public."client_ID_seq"'::regclass);


--
-- TOC entry 3299 (class 2604 OID 32935)
-- Name: insurer ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurer ALTER COLUMN "ID" SET DEFAULT nextval('public."insurer_ID_seq"'::regclass);


--
-- TOC entry 3301 (class 2604 OID 41122)
-- Name: mechanic ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mechanic ALTER COLUMN "ID" SET DEFAULT nextval('public."mechanic_ID_seq"'::regclass);


--
-- TOC entry 3306 (class 2604 OID 41172)
-- Name: order_service ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_service ALTER COLUMN "ID" SET DEFAULT nextval('public.order_service_service_id_seq'::regclass);


--
-- TOC entry 3304 (class 2604 OID 41152)
-- Name: part ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.part ALTER COLUMN "ID" SET DEFAULT nextval('public."part_ID_seq"'::regclass);


--
-- TOC entry 3308 (class 2604 OID 41200)
-- Name: payment ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment ALTER COLUMN "ID" SET DEFAULT nextval('public."payment_ID_seq"'::regclass);


--
-- TOC entry 3303 (class 2604 OID 41142)
-- Name: service ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service ALTER COLUMN "ID" SET DEFAULT nextval('public."service_ID_seq"'::regclass);


--
-- TOC entry 3302 (class 2604 OID 41132)
-- Name: vehicle ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle ALTER COLUMN "ID" SET DEFAULT nextval('public."vehicle_ID_seq"'::regclass);


--
-- TOC entry 3307 (class 2604 OID 41182)
-- Name: work_order ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_order ALTER COLUMN "ID" SET DEFAULT nextval('public."work_order_ID_seq"'::regclass);


--
-- TOC entry 3484 (class 0 OID 41158)
-- Dependencies: 227
-- Data for Name: appointment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.appointment ("ID", appointment_date, reason, client_id, vehicle_id) FROM stdin;
\.


--
-- TOC entry 3474 (class 0 OID 41108)
-- Dependencies: 217
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.client ("ID", "name ", "phone ", email) FROM stdin;
\.


--
-- TOC entry 3473 (class 0 OID 32932)
-- Dependencies: 216
-- Data for Name: insurer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insurer ("ID", name, policy, validity) FROM stdin;
\.


--
-- TOC entry 3476 (class 0 OID 41118)
-- Dependencies: 219
-- Data for Name: mechanic; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mechanic ("ID", name, specialty) FROM stdin;
\.


--
-- TOC entry 3490 (class 0 OID 41188)
-- Dependencies: 233
-- Data for Name: order_part; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_part (order_id, "part_id ", quantity, subtotal) FROM stdin;
\.


--
-- TOC entry 3486 (class 0 OID 41168)
-- Dependencies: 229
-- Data for Name: order_service; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_service ("ID", "service_id ", quantity, "subtotal ") FROM stdin;
\.


--
-- TOC entry 3482 (class 0 OID 41148)
-- Dependencies: 225
-- Data for Name: part; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.part ("ID", "description  ", unit_price) FROM stdin;
\.


--
-- TOC entry 3491 (class 0 OID 41196)
-- Dependencies: 234
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment ("ID", "order_id  ", total_amount, payment_date) FROM stdin;
\.


--
-- TOC entry 3480 (class 0 OID 41138)
-- Dependencies: 223
-- Data for Name: service; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service ("ID", description, "labor_cost ") FROM stdin;
\.


--
-- TOC entry 3478 (class 0 OID 41128)
-- Dependencies: 221
-- Data for Name: vehicle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vehicle ("ID", plate, "brand ", "model ", "client_id ", insurer_id) FROM stdin;
\.


--
-- TOC entry 3488 (class 0 OID 41178)
-- Dependencies: 231
-- Data for Name: work_order; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.work_order ("ID", work_date, status, vehicle_id, mechanic_id) FROM stdin;
\.


--
-- TOC entry 3508 (class 0 OID 0)
-- Dependencies: 228
-- Name: appointment_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."appointment_ID_seq"', 1, false);


--
-- TOC entry 3509 (class 0 OID 0)
-- Dependencies: 218
-- Name: client_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."client_ID_seq"', 1, false);


--
-- TOC entry 3510 (class 0 OID 0)
-- Dependencies: 215
-- Name: insurer_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."insurer_ID_seq"', 1, false);


--
-- TOC entry 3511 (class 0 OID 0)
-- Dependencies: 220
-- Name: mechanic_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."mechanic_ID_seq"', 1, false);


--
-- TOC entry 3512 (class 0 OID 0)
-- Dependencies: 230
-- Name: order_service_service_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_service_service_id_seq', 1, false);


--
-- TOC entry 3513 (class 0 OID 0)
-- Dependencies: 226
-- Name: part_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."part_ID_seq"', 1, false);


--
-- TOC entry 3514 (class 0 OID 0)
-- Dependencies: 235
-- Name: payment_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."payment_ID_seq"', 1, false);


--
-- TOC entry 3515 (class 0 OID 0)
-- Dependencies: 224
-- Name: service_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."service_ID_seq"', 1, false);


--
-- TOC entry 3516 (class 0 OID 0)
-- Dependencies: 222
-- Name: vehicle_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."vehicle_ID_seq"', 1, false);


--
-- TOC entry 3517 (class 0 OID 0)
-- Dependencies: 232
-- Name: work_order_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."work_order_ID_seq"', 1, false);


--
-- TOC entry 3322 (class 2606 OID 41167)
-- Name: appointment appointment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment
    ADD CONSTRAINT appointment_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3312 (class 2606 OID 41117)
-- Name: client client_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT client_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3310 (class 2606 OID 32937)
-- Name: insurer insurer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurer
    ADD CONSTRAINT insurer_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3314 (class 2606 OID 41127)
-- Name: mechanic mechanic_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mechanic
    ADD CONSTRAINT mechanic_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3324 (class 2606 OID 41177)
-- Name: order_service order_service_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_service
    ADD CONSTRAINT order_service_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3320 (class 2606 OID 41157)
-- Name: part part_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.part
    ADD CONSTRAINT part_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3328 (class 2606 OID 41205)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3318 (class 2606 OID 41147)
-- Name: service service_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service
    ADD CONSTRAINT service_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3316 (class 2606 OID 41137)
-- Name: vehicle vehicle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_pkey PRIMARY KEY ("ID");


--
-- TOC entry 3326 (class 2606 OID 41187)
-- Name: work_order work_order_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_pkey PRIMARY KEY ("ID");


-- Completed on 2025-09-13 11:57:02

--
-- PostgreSQL database dump complete
--

\unrestrict 9bJoOxZBCYRwqrDCgWIFagXC82L1KU7S0HpuLoYNChmLbGnMASXrgHQwUPaahlV

