--
-- PostgreSQL database dump
--

-- Dumped from database version 16.10 (Ubuntu 16.10-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 17.0

-- Started on 2025-09-13 15:22:10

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
-- TOC entry 3513 (class 1262 OID 32774)
-- Name: automotrix; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE automotrix WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C.UTF-8';


ALTER DATABASE automotrix OWNER TO postgres;

\connect automotrix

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
-- TOC entry 861 (class 1247 OID 32825)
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
-- TOC entry 230 (class 1259 OID 41276)
-- Name: appointment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.appointment (
    id integer NOT NULL,
    appointment_date date NOT NULL,
    reason character varying(200) NOT NULL,
    client_id integer,
    vehicle_id integer
);


ALTER TABLE public.appointment OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 41275)
-- Name: appointment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.appointment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.appointment_id_seq OWNER TO postgres;

--
-- TOC entry 3514 (class 0 OID 0)
-- Dependencies: 229
-- Name: appointment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.appointment_id_seq OWNED BY public.appointment.id;


--
-- TOC entry 216 (class 1259 OID 41208)
-- Name: client; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.client (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    phone character varying(20) NOT NULL,
    email character varying(100) NOT NULL
);


ALTER TABLE public.client OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 41207)
-- Name: client_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.client_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.client_id_seq OWNER TO postgres;

--
-- TOC entry 3515 (class 0 OID 0)
-- Dependencies: 215
-- Name: client_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.client_id_seq OWNED BY public.client.id;


--
-- TOC entry 218 (class 1259 OID 41215)
-- Name: insurer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.insurer (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    policy character varying(50) NOT NULL,
    validity date NOT NULL
);


ALTER TABLE public.insurer OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 41214)
-- Name: insurer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.insurer ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.insurer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 41221)
-- Name: mechanic; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mechanic (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    speciality character varying(50) NOT NULL
);


ALTER TABLE public.mechanic OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 41220)
-- Name: mechanic_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.mechanic_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mechanic_id_seq OWNER TO postgres;

--
-- TOC entry 3516 (class 0 OID 0)
-- Dependencies: 219
-- Name: mechanic_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.mechanic_id_seq OWNED BY public.mechanic.id;


--
-- TOC entry 234 (class 1259 OID 41310)
-- Name: order_part; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_part (
    id integer NOT NULL,
    order_id integer,
    part_id integer,
    quantity integer NOT NULL,
    subtotal numeric(10,2) NOT NULL
);


ALTER TABLE public.order_part OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 41309)
-- Name: order_part_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_part_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_part_id_seq OWNER TO postgres;

--
-- TOC entry 3517 (class 0 OID 0)
-- Dependencies: 233
-- Name: order_part_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_part_id_seq OWNED BY public.order_part.id;


--
-- TOC entry 232 (class 1259 OID 41293)
-- Name: order_service; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_service (
    id integer NOT NULL,
    order_id integer,
    service_id integer,
    quantity integer NOT NULL,
    subtotal numeric(10,2) NOT NULL
);


ALTER TABLE public.order_service OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 41292)
-- Name: order_service_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_service_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_service_id_seq OWNER TO postgres;

--
-- TOC entry 3518 (class 0 OID 0)
-- Dependencies: 231
-- Name: order_service_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_service_id_seq OWNED BY public.order_service.id;


--
-- TOC entry 226 (class 1259 OID 41252)
-- Name: part; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.part (
    id integer NOT NULL,
    decription character varying(100) NOT NULL,
    unit_price numeric(10,2) NOT NULL
);


ALTER TABLE public.part OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 41251)
-- Name: part_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.part_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.part_id_seq OWNER TO postgres;

--
-- TOC entry 3519 (class 0 OID 0)
-- Dependencies: 225
-- Name: part_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.part_id_seq OWNED BY public.part.id;


--
-- TOC entry 236 (class 1259 OID 41327)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    id integer NOT NULL,
    order_id integer,
    total_amount numeric(10,2) NOT NULL,
    payment_date date
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 41326)
-- Name: payment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_id_seq OWNER TO postgres;

--
-- TOC entry 3520 (class 0 OID 0)
-- Dependencies: 235
-- Name: payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_id_seq OWNED BY public.payment.id;


--
-- TOC entry 224 (class 1259 OID 41245)
-- Name: service; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service (
    id integer NOT NULL,
    description character varying(200) NOT NULL,
    labor_cost numeric(10,2) NOT NULL
);


ALTER TABLE public.service OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 41244)
-- Name: service_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.service_id_seq OWNER TO postgres;

--
-- TOC entry 3521 (class 0 OID 0)
-- Dependencies: 223
-- Name: service_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_id_seq OWNED BY public.service.id;


--
-- TOC entry 222 (class 1259 OID 41228)
-- Name: vehicle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vehicle (
    id integer NOT NULL,
    plate character varying(10) NOT NULL,
    brand character varying(50) NOT NULL,
    model character varying(50) NOT NULL,
    cliente_id integer,
    insurer_id integer
);


ALTER TABLE public.vehicle OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 41227)
-- Name: vehicle_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vehicle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vehicle_id_seq OWNER TO postgres;

--
-- TOC entry 3522 (class 0 OID 0)
-- Dependencies: 221
-- Name: vehicle_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vehicle_id_seq OWNED BY public.vehicle.id;


--
-- TOC entry 228 (class 1259 OID 41259)
-- Name: work_order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.work_order (
    id integer NOT NULL,
    work_dte date NOT NULL,
    status character varying(20) NOT NULL,
    vehicle_id integer NOT NULL,
    mechanic_id integer NOT NULL
);


ALTER TABLE public.work_order OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 41258)
-- Name: work_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.work_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.work_order_id_seq OWNER TO postgres;

--
-- TOC entry 3523 (class 0 OID 0)
-- Dependencies: 227
-- Name: work_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.work_order_id_seq OWNED BY public.work_order.id;


--
-- TOC entry 3306 (class 2604 OID 41279)
-- Name: appointment id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment ALTER COLUMN id SET DEFAULT nextval('public.appointment_id_seq'::regclass);


--
-- TOC entry 3300 (class 2604 OID 41211)
-- Name: client id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.client ALTER COLUMN id SET DEFAULT nextval('public.client_id_seq'::regclass);


--
-- TOC entry 3301 (class 2604 OID 41224)
-- Name: mechanic id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mechanic ALTER COLUMN id SET DEFAULT nextval('public.mechanic_id_seq'::regclass);


--
-- TOC entry 3308 (class 2604 OID 41313)
-- Name: order_part id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_part ALTER COLUMN id SET DEFAULT nextval('public.order_part_id_seq'::regclass);


--
-- TOC entry 3307 (class 2604 OID 41296)
-- Name: order_service id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_service ALTER COLUMN id SET DEFAULT nextval('public.order_service_id_seq'::regclass);


--
-- TOC entry 3304 (class 2604 OID 41255)
-- Name: part id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.part ALTER COLUMN id SET DEFAULT nextval('public.part_id_seq'::regclass);


--
-- TOC entry 3309 (class 2604 OID 41330)
-- Name: payment id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment ALTER COLUMN id SET DEFAULT nextval('public.payment_id_seq'::regclass);


--
-- TOC entry 3303 (class 2604 OID 41248)
-- Name: service id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service ALTER COLUMN id SET DEFAULT nextval('public.service_id_seq'::regclass);


--
-- TOC entry 3302 (class 2604 OID 41231)
-- Name: vehicle id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle ALTER COLUMN id SET DEFAULT nextval('public.vehicle_id_seq'::regclass);


--
-- TOC entry 3305 (class 2604 OID 41262)
-- Name: work_order id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_order ALTER COLUMN id SET DEFAULT nextval('public.work_order_id_seq'::regclass);


--
-- TOC entry 3501 (class 0 OID 41276)
-- Dependencies: 230
-- Data for Name: appointment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.appointment (id, appointment_date, reason, client_id, vehicle_id) FROM stdin;
\.


--
-- TOC entry 3487 (class 0 OID 41208)
-- Dependencies: 216
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.client (id, name, phone, email) FROM stdin;
\.


--
-- TOC entry 3489 (class 0 OID 41215)
-- Dependencies: 218
-- Data for Name: insurer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insurer (id, name, policy, validity) FROM stdin;
\.


--
-- TOC entry 3491 (class 0 OID 41221)
-- Dependencies: 220
-- Data for Name: mechanic; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mechanic (id, name, speciality) FROM stdin;
\.


--
-- TOC entry 3505 (class 0 OID 41310)
-- Dependencies: 234
-- Data for Name: order_part; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_part (id, order_id, part_id, quantity, subtotal) FROM stdin;
\.


--
-- TOC entry 3503 (class 0 OID 41293)
-- Dependencies: 232
-- Data for Name: order_service; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_service (id, order_id, service_id, quantity, subtotal) FROM stdin;
\.


--
-- TOC entry 3497 (class 0 OID 41252)
-- Dependencies: 226
-- Data for Name: part; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.part (id, decription, unit_price) FROM stdin;
\.


--
-- TOC entry 3507 (class 0 OID 41327)
-- Dependencies: 236
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (id, order_id, total_amount, payment_date) FROM stdin;
\.


--
-- TOC entry 3495 (class 0 OID 41245)
-- Dependencies: 224
-- Data for Name: service; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service (id, description, labor_cost) FROM stdin;
\.


--
-- TOC entry 3493 (class 0 OID 41228)
-- Dependencies: 222
-- Data for Name: vehicle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vehicle (id, plate, brand, model, cliente_id, insurer_id) FROM stdin;
\.


--
-- TOC entry 3499 (class 0 OID 41259)
-- Dependencies: 228
-- Data for Name: work_order; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.work_order (id, work_dte, status, vehicle_id, mechanic_id) FROM stdin;
\.


--
-- TOC entry 3524 (class 0 OID 0)
-- Dependencies: 229
-- Name: appointment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.appointment_id_seq', 1, false);


--
-- TOC entry 3525 (class 0 OID 0)
-- Dependencies: 215
-- Name: client_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.client_id_seq', 1, false);


--
-- TOC entry 3526 (class 0 OID 0)
-- Dependencies: 217
-- Name: insurer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.insurer_id_seq', 1, false);


--
-- TOC entry 3527 (class 0 OID 0)
-- Dependencies: 219
-- Name: mechanic_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mechanic_id_seq', 1, false);


--
-- TOC entry 3528 (class 0 OID 0)
-- Dependencies: 233
-- Name: order_part_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_part_id_seq', 1, false);


--
-- TOC entry 3529 (class 0 OID 0)
-- Dependencies: 231
-- Name: order_service_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_service_id_seq', 1, false);


--
-- TOC entry 3530 (class 0 OID 0)
-- Dependencies: 225
-- Name: part_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.part_id_seq', 1, false);


--
-- TOC entry 3531 (class 0 OID 0)
-- Dependencies: 235
-- Name: payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_id_seq', 1, false);


--
-- TOC entry 3532 (class 0 OID 0)
-- Dependencies: 223
-- Name: service_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_id_seq', 1, false);


--
-- TOC entry 3533 (class 0 OID 0)
-- Dependencies: 221
-- Name: vehicle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vehicle_id_seq', 1, false);


--
-- TOC entry 3534 (class 0 OID 0)
-- Dependencies: 227
-- Name: work_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.work_order_id_seq', 1, false);


--
-- TOC entry 3325 (class 2606 OID 41281)
-- Name: appointment appointment_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment
    ADD CONSTRAINT appointment_pk PRIMARY KEY (id);


--
-- TOC entry 3311 (class 2606 OID 41213)
-- Name: client client_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT client_pk PRIMARY KEY (id);


--
-- TOC entry 3313 (class 2606 OID 41219)
-- Name: insurer insurer_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurer
    ADD CONSTRAINT insurer_pk PRIMARY KEY (id);


--
-- TOC entry 3315 (class 2606 OID 41226)
-- Name: mechanic mechanic_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mechanic
    ADD CONSTRAINT mechanic_pk PRIMARY KEY (id);


--
-- TOC entry 3329 (class 2606 OID 41315)
-- Name: order_part order_part_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_part
    ADD CONSTRAINT order_part_pk PRIMARY KEY (id);


--
-- TOC entry 3327 (class 2606 OID 41298)
-- Name: order_service order_service_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_service
    ADD CONSTRAINT order_service_pk PRIMARY KEY (id);


--
-- TOC entry 3321 (class 2606 OID 41257)
-- Name: part part_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.part
    ADD CONSTRAINT part_pk PRIMARY KEY (id);


--
-- TOC entry 3331 (class 2606 OID 41332)
-- Name: payment payment_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pk PRIMARY KEY (id);


--
-- TOC entry 3319 (class 2606 OID 41250)
-- Name: service service_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service
    ADD CONSTRAINT service_pk PRIMARY KEY (id);


--
-- TOC entry 3317 (class 2606 OID 41233)
-- Name: vehicle vehicle_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_pk PRIMARY KEY (id);


--
-- TOC entry 3323 (class 2606 OID 41264)
-- Name: work_order work_order_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_pk PRIMARY KEY (id);


--
-- TOC entry 3336 (class 2606 OID 41282)
-- Name: appointment appointment_client_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment
    ADD CONSTRAINT appointment_client_fk FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- TOC entry 3337 (class 2606 OID 41287)
-- Name: appointment appointment_vehicle_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment
    ADD CONSTRAINT appointment_vehicle_fk FOREIGN KEY (vehicle_id) REFERENCES public.vehicle(id);


--
-- TOC entry 3340 (class 2606 OID 41321)
-- Name: order_part order_part_part_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_part
    ADD CONSTRAINT order_part_part_fk FOREIGN KEY (part_id) REFERENCES public.part(id);


--
-- TOC entry 3341 (class 2606 OID 41316)
-- Name: order_part order_part_work_order_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_part
    ADD CONSTRAINT order_part_work_order_fk FOREIGN KEY (order_id) REFERENCES public.work_order(id);


--
-- TOC entry 3338 (class 2606 OID 41304)
-- Name: order_service order_service_service_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_service
    ADD CONSTRAINT order_service_service_fk FOREIGN KEY (service_id) REFERENCES public.service(id);


--
-- TOC entry 3339 (class 2606 OID 41299)
-- Name: order_service order_service_work_order_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_service
    ADD CONSTRAINT order_service_work_order_fk FOREIGN KEY (order_id) REFERENCES public.work_order(id);


--
-- TOC entry 3342 (class 2606 OID 41333)
-- Name: payment payment_work_order_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_work_order_fk FOREIGN KEY (order_id) REFERENCES public.work_order(id);


--
-- TOC entry 3332 (class 2606 OID 41234)
-- Name: vehicle vehicle_client_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_client_fk FOREIGN KEY (cliente_id) REFERENCES public.client(id);


--
-- TOC entry 3333 (class 2606 OID 41239)
-- Name: vehicle vehicle_insurer_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_insurer_fk FOREIGN KEY (insurer_id) REFERENCES public.insurer(id);


--
-- TOC entry 3334 (class 2606 OID 41270)
-- Name: work_order work_order_mechanic_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_mechanic_fk FOREIGN KEY (mechanic_id) REFERENCES public.mechanic(id);


--
-- TOC entry 3335 (class 2606 OID 41265)
-- Name: work_order work_order_vehicle_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_vehicle_fk FOREIGN KEY (vehicle_id) REFERENCES public.vehicle(id);


-- Completed on 2025-09-13 15:22:10

--
-- PostgreSQL database dump complete
--

