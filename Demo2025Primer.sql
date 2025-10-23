--
-- PostgreSQL database dump
--

\restrict 5dqZPBvx0To10rmXSVbC8aKJHthyOnloln7SBd24ch5BjXiB6fWzBmOXE9yw6QT

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-23 14:42:06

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
-- TOC entry 228 (class 1259 OID 17555)
-- Name: materials; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.materials (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    material_type_id integer NOT NULL,
    price numeric(10,2) NOT NULL,
    stock_quantity real NOT NULL,
    min_stock_quantity real NOT NULL,
    package_quantity real,
    unit_id integer NOT NULL
);


ALTER TABLE public.materials OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17554)
-- Name: materials_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.materials_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.materials_id_seq OWNER TO postgres;

--
-- TOC entry 4993 (class 0 OID 0)
-- Dependencies: 227
-- Name: materials_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.materials_id_seq OWNED BY public.materials.id;


--
-- TOC entry 231 (class 1259 OID 17585)
-- Name: materialsuppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.materialsuppliers (
    material_id integer NOT NULL,
    supplier_id integer NOT NULL
);


ALTER TABLE public.materialsuppliers OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 17521)
-- Name: materialtypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.materialtypes (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    loss_percentage real NOT NULL
);


ALTER TABLE public.materialtypes OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17520)
-- Name: materialtypes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.materialtypes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.materialtypes_id_seq OWNER TO postgres;

--
-- TOC entry 4994 (class 0 OID 0)
-- Dependencies: 221
-- Name: materialtypes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.materialtypes_id_seq OWNED BY public.materialtypes.id;


--
-- TOC entry 232 (class 1259 OID 17600)
-- Name: productmaterials; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.productmaterials (
    product_id integer NOT NULL,
    material_id integer NOT NULL,
    quantity real NOT NULL
);


ALTER TABLE public.productmaterials OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 17572)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    article_number character varying(50) NOT NULL,
    name character varying(255) NOT NULL,
    product_type_id integer NOT NULL,
    min_price_for_agent numeric(10,2),
    roll_width numeric(10,2)
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17571)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- TOC entry 4995 (class 0 OID 0)
-- Dependencies: 229
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 220 (class 1259 OID 17512)
-- Name: producttypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.producttypes (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    coefficient numeric(10,2) NOT NULL
);


ALTER TABLE public.producttypes OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17511)
-- Name: producttypes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.producttypes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.producttypes_id_seq OWNER TO postgres;

--
-- TOC entry 4996 (class 0 OID 0)
-- Dependencies: 219
-- Name: producttypes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.producttypes_id_seq OWNED BY public.producttypes.id;


--
-- TOC entry 226 (class 1259 OID 17539)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    supplier_type_id integer NOT NULL,
    inn character varying(12) NOT NULL,
    rating integer,
    start_date date
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17538)
-- Name: suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.suppliers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_id_seq OWNER TO postgres;

--
-- TOC entry 4997 (class 0 OID 0)
-- Dependencies: 225
-- Name: suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.suppliers_id_seq OWNED BY public.suppliers.id;


--
-- TOC entry 218 (class 1259 OID 17503)
-- Name: suppliertypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliertypes (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.suppliertypes OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17502)
-- Name: suppliertypes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.suppliertypes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliertypes_id_seq OWNER TO postgres;

--
-- TOC entry 4998 (class 0 OID 0)
-- Dependencies: 217
-- Name: suppliertypes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.suppliertypes_id_seq OWNED BY public.suppliertypes.id;


--
-- TOC entry 224 (class 1259 OID 17530)
-- Name: units; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.units (
    id integer NOT NULL,
    name character varying(20) NOT NULL
);


ALTER TABLE public.units OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17529)
-- Name: units_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.units_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.units_id_seq OWNER TO postgres;

--
-- TOC entry 4999 (class 0 OID 0)
-- Dependencies: 223
-- Name: units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.units_id_seq OWNED BY public.units.id;


--
-- TOC entry 4785 (class 2604 OID 17558)
-- Name: materials id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materials ALTER COLUMN id SET DEFAULT nextval('public.materials_id_seq'::regclass);


--
-- TOC entry 4782 (class 2604 OID 17524)
-- Name: materialtypes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materialtypes ALTER COLUMN id SET DEFAULT nextval('public.materialtypes_id_seq'::regclass);


--
-- TOC entry 4786 (class 2604 OID 17575)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4781 (class 2604 OID 17515)
-- Name: producttypes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.producttypes ALTER COLUMN id SET DEFAULT nextval('public.producttypes_id_seq'::regclass);


--
-- TOC entry 4784 (class 2604 OID 17542)
-- Name: suppliers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id SET DEFAULT nextval('public.suppliers_id_seq'::regclass);


--
-- TOC entry 4780 (class 2604 OID 17506)
-- Name: suppliertypes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliertypes ALTER COLUMN id SET DEFAULT nextval('public.suppliertypes_id_seq'::regclass);


--
-- TOC entry 4783 (class 2604 OID 17533)
-- Name: units id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.units ALTER COLUMN id SET DEFAULT nextval('public.units_id_seq'::regclass);


--
-- TOC entry 4983 (class 0 OID 17555)
-- Dependencies: 228
-- Data for Name: materials; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.materials (id, name, material_type_id, price, stock_quantity, min_stock_quantity, package_quantity, unit_id) FROM stdin;
1	Глина	1	15.29	1570	5500	30	1
2	Каолин	1	18.20	1030	3500	25	1
3	Гидрослюда	1	17.20	2147	3500	25	1
4	Монтмориллонит	1	17.67	3000	3000	30	1
5	Перлит	2	13.99	150	1000	50	2
6	Стекло	2	2.40	3000	1500	500	1
7	Дегидратированная глина	2	21.95	3000	2500	20	1
8	Шамот	2	27.50	2300	1960	20	1
9	Техническая сода	3	54.55	1200	1500	25	1
10	Жидкое стекло	3	76.59	500	1500	15	1
11	Кварц	4	375.96	1500	2500	10	1
12	Полевой шпат	4	15.99	750	1500	100	1
13	Краска-раствор	5	200.90	1496	2500	5	2
14	Порошок цветной	5	84.39	511	1750	25	1
15	Кварцевый песок	2	4.29	3000	1600	50	1
16	Жильный кварц	2	18.60	2556	1600	25	1
17	Барий углекислый	4	303.64	340	1500	25	1
18	Бура техническая	4	125.99	165	1300	25	1
19	Углещелочной реагент	3	3.45	450	1100	25	1
20	Пирофосфат натрия	3	700.99	356	1200	25	1
21	1	1	2.00	4	5	56	2
\.


--
-- TOC entry 4986 (class 0 OID 17585)
-- Dependencies: 231
-- Data for Name: materialsuppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.materialsuppliers (material_id, supplier_id) FROM stdin;
13	19
2	3
2	9
6	19
15	1
5	6
1	4
15	20
7	9
12	4
1	1
14	19
16	17
12	1
3	9
6	20
12	12
4	9
11	11
17	17
10	12
8	17
1	6
11	15
3	3
5	9
8	19
17	20
18	20
9	18
20	20
3	4
16	15
5	10
15	15
4	4
13	12
6	7
14	12
2	1
10	18
18	7
7	11
18	13
4	3
10	16
10	7
14	16
14	8
19	16
11	14
16	13
13	16
11	13
7	2
15	14
17	7
8	2
7	7
3	5
20	7
5	5
9	7
1	10
9	16
4	10
19	12
9	8
18	2
20	5
16	10
6	2
19	8
17	5
20	8
2	5
8	11
19	5
13	8
12	10
\.


--
-- TOC entry 4977 (class 0 OID 17521)
-- Dependencies: 222
-- Data for Name: materialtypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.materialtypes (id, name, loss_percentage) FROM stdin;
1	Пластичные материалы	0.0012
2	Добавка	0.002
3	Электролит	0.0015
4	Глазурь	0.003
5	Пигмент	0.0025
\.


--
-- TOC entry 4987 (class 0 OID 17600)
-- Dependencies: 232
-- Data for Name: productmaterials; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.productmaterials (product_id, material_id, quantity) FROM stdin;
1	1	2.5
1	2	1.8
2	8	3
2	7	1.5
3	2	4
3	11	1.2
4	15	2
4	1	2
1	4	1
\.


--
-- TOC entry 4985 (class 0 OID 17572)
-- Dependencies: 230
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, article_number, name, product_type_id, min_price_for_agent, roll_width) FROM stdin;
2	P-002	Плитка "Скандинавский лофт"	2	890.50	45.00
3	P-003	Плитка "Мраморная классика"	3	1200.00	60.00
4	P-004	Плитка "Золотой песок"	4	750.75	30.00
6	1	пример	2	25.00	9879.00
1	P-001	Плитка "Лазурный берег"	1	650.00	30.00
\.


--
-- TOC entry 4975 (class 0 OID 17512)
-- Dependencies: 220
-- Data for Name: producttypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.producttypes (id, name, coefficient) FROM stdin;
1	Тип продукции 1	1.20
2	Тип продукции 2	8.59
3	Тип продукции 3	3.45
4	Тип продукции 4	5.60
\.


--
-- TOC entry 4981 (class 0 OID 17539)
-- Dependencies: 226
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliers (id, name, supplier_type_id, inn, rating, start_date) FROM stdin;
1	БрянскСтройресурс	1	9432455179	8	2015-12-20
2	Стройкомплект	1	7803888520	7	2017-09-13
3	Железногорская руда	2	8430391035	7	2016-12-23
4	Белая гора	2	4318170454	8	2019-05-27
5	Тульский обрабатывающий завод	2	7687851800	7	2015-06-16
6	ГорТехРазработка	3	6119144874	9	2021-12-27
7	Сапфир	4	1122170258	3	2022-04-10
8	ХимБытСервис	3	8355114917	5	2022-03-13
9	ВоронежРудоКомбинат	4	3532367439	8	2023-11-11
10	Смоленский добывающий комбинат	4	2362431140	3	2018-11-23
11	МосКарьер	3	4159215346	2	2012-07-07
12	КурскРесурс	1	9032455179	4	2021-07-23
13	Нижегородская разработка	4	3776671267	9	2016-05-23
14	Речная долина	4	7447864518	8	2015-06-25
15	Карелия добыча	3	9037040523	6	2017-03-09
16	Московский ХимЗавод	3	6221520857	4	2015-07-05
17	Горная компания	1	2262431140	3	2020-12-22
18	Минерал Ресурс	2	4155215346	7	2015-05-22
19	Арсенал	1	3961234561	5	2010-11-25
20	КамчаткаСтройМинералы	1	9600275878	7	2016-12-20
\.


--
-- TOC entry 4973 (class 0 OID 17503)
-- Dependencies: 218
-- Data for Name: suppliertypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliertypes (id, name) FROM stdin;
1	ЗАО
2	ООО
3	ПАО
4	ОАО
\.


--
-- TOC entry 4979 (class 0 OID 17530)
-- Dependencies: 224
-- Data for Name: units; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.units (id, name) FROM stdin;
1	кг
2	л
\.


--
-- TOC entry 5000 (class 0 OID 0)
-- Dependencies: 227
-- Name: materials_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.materials_id_seq', 21, true);


--
-- TOC entry 5001 (class 0 OID 0)
-- Dependencies: 221
-- Name: materialtypes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.materialtypes_id_seq', 5, true);


--
-- TOC entry 5002 (class 0 OID 0)
-- Dependencies: 229
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 6, true);


--
-- TOC entry 5003 (class 0 OID 0)
-- Dependencies: 219
-- Name: producttypes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.producttypes_id_seq', 4, true);


--
-- TOC entry 5004 (class 0 OID 0)
-- Dependencies: 225
-- Name: suppliers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.suppliers_id_seq', 20, true);


--
-- TOC entry 5005 (class 0 OID 0)
-- Dependencies: 217
-- Name: suppliertypes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.suppliertypes_id_seq', 4, true);


--
-- TOC entry 5006 (class 0 OID 0)
-- Dependencies: 223
-- Name: units_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.units_id_seq', 2, true);


--
-- TOC entry 4810 (class 2606 OID 17560)
-- Name: materials materials_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materials
    ADD CONSTRAINT materials_pkey PRIMARY KEY (id);


--
-- TOC entry 4816 (class 2606 OID 17589)
-- Name: materialsuppliers materialsuppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materialsuppliers
    ADD CONSTRAINT materialsuppliers_pkey PRIMARY KEY (material_id, supplier_id);


--
-- TOC entry 4796 (class 2606 OID 17528)
-- Name: materialtypes materialtypes_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materialtypes
    ADD CONSTRAINT materialtypes_name_key UNIQUE (name);


--
-- TOC entry 4798 (class 2606 OID 17526)
-- Name: materialtypes materialtypes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materialtypes
    ADD CONSTRAINT materialtypes_pkey PRIMARY KEY (id);


--
-- TOC entry 4818 (class 2606 OID 17604)
-- Name: productmaterials productmaterials_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productmaterials
    ADD CONSTRAINT productmaterials_pkey PRIMARY KEY (product_id, material_id);


--
-- TOC entry 4812 (class 2606 OID 17579)
-- Name: products products_article_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_article_number_key UNIQUE (article_number);


--
-- TOC entry 4814 (class 2606 OID 17577)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- TOC entry 4792 (class 2606 OID 17519)
-- Name: producttypes producttypes_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.producttypes
    ADD CONSTRAINT producttypes_name_key UNIQUE (name);


--
-- TOC entry 4794 (class 2606 OID 17517)
-- Name: producttypes producttypes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.producttypes
    ADD CONSTRAINT producttypes_pkey PRIMARY KEY (id);


--
-- TOC entry 4804 (class 2606 OID 17548)
-- Name: suppliers suppliers_inn_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_inn_key UNIQUE (inn);


--
-- TOC entry 4806 (class 2606 OID 17546)
-- Name: suppliers suppliers_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_name_key UNIQUE (name);


--
-- TOC entry 4808 (class 2606 OID 17544)
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (id);


--
-- TOC entry 4788 (class 2606 OID 17510)
-- Name: suppliertypes suppliertypes_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliertypes
    ADD CONSTRAINT suppliertypes_name_key UNIQUE (name);


--
-- TOC entry 4790 (class 2606 OID 17508)
-- Name: suppliertypes suppliertypes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliertypes
    ADD CONSTRAINT suppliertypes_pkey PRIMARY KEY (id);


--
-- TOC entry 4800 (class 2606 OID 17537)
-- Name: units units_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT units_name_key UNIQUE (name);


--
-- TOC entry 4802 (class 2606 OID 17535)
-- Name: units units_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT units_pkey PRIMARY KEY (id);


--
-- TOC entry 4820 (class 2606 OID 17561)
-- Name: materials materials_material_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materials
    ADD CONSTRAINT materials_material_type_id_fkey FOREIGN KEY (material_type_id) REFERENCES public.materialtypes(id);


--
-- TOC entry 4821 (class 2606 OID 17566)
-- Name: materials materials_unit_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materials
    ADD CONSTRAINT materials_unit_id_fkey FOREIGN KEY (unit_id) REFERENCES public.units(id);


--
-- TOC entry 4823 (class 2606 OID 17590)
-- Name: materialsuppliers materialsuppliers_material_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materialsuppliers
    ADD CONSTRAINT materialsuppliers_material_id_fkey FOREIGN KEY (material_id) REFERENCES public.materials(id) ON DELETE CASCADE;


--
-- TOC entry 4824 (class 2606 OID 17595)
-- Name: materialsuppliers materialsuppliers_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materialsuppliers
    ADD CONSTRAINT materialsuppliers_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON DELETE CASCADE;


--
-- TOC entry 4825 (class 2606 OID 17610)
-- Name: productmaterials productmaterials_material_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productmaterials
    ADD CONSTRAINT productmaterials_material_id_fkey FOREIGN KEY (material_id) REFERENCES public.materials(id) ON DELETE CASCADE;


--
-- TOC entry 4826 (class 2606 OID 17605)
-- Name: productmaterials productmaterials_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productmaterials
    ADD CONSTRAINT productmaterials_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- TOC entry 4822 (class 2606 OID 17580)
-- Name: products products_product_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_product_type_id_fkey FOREIGN KEY (product_type_id) REFERENCES public.producttypes(id);


--
-- TOC entry 4819 (class 2606 OID 17549)
-- Name: suppliers suppliers_supplier_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_supplier_type_id_fkey FOREIGN KEY (supplier_type_id) REFERENCES public.suppliertypes(id);


-- Completed on 2025-10-23 14:42:07

--
-- PostgreSQL database dump complete
--

\unrestrict 5dqZPBvx0To10rmXSVbC8aKJHthyOnloln7SBd24ch5BjXiB6fWzBmOXE9yw6QT

