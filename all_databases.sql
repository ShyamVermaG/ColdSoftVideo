--
-- PostgreSQL database cluster dump
--

\restrict q11SMwo3bZrVsK9m08Syfc3LPjbv6vcETeIxw0EyqcFBVFUeCTcSrJzcW3kESfh

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:CvWozRZOy0R7j/aboByk+Q==$YIH5K9wldb/YSSQW2Bp4hh7s6McWQTf8XHU+2qv5kfo=:Y0aKp4mr7BYLEclogRZmQe0vksOmT6QvcN8GnnLl7Zs=';
--
-- User Configurations
--

--
-- User Config "postgres"
--

ALTER ROLE postgres SET client_encoding TO 'utf8';
--
-- User Config "postgres"
--

ALTER ROLE postgres SET default_transaction_isolation TO 'read committed';
--
-- User Config "postgres"
--

ALTER ROLE postgres SET "TimeZone" TO 'UTC';






\unrestrict q11SMwo3bZrVsK9m08Syfc3LPjbv6vcETeIxw0EyqcFBVFUeCTcSrJzcW3kESfh

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict qDAJ0GCwhBlmyCcxzFwX3sXXttnjs43vG8mdUk3MfuTP5nJ8hZYEKjSVQ5TKG1h

-- Dumped from database version 14.22 (Ubuntu 14.22-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.22 (Ubuntu 14.22-0ubuntu0.22.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

\unrestrict qDAJ0GCwhBlmyCcxzFwX3sXXttnjs43vG8mdUk3MfuTP5nJ8hZYEKjSVQ5TKG1h

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict BtLzRx7eC4vohMnLzcqtm0g5bKa2yAheduVUiOpiqt5IsKZFejjuU4hVGqusqQm

-- Dumped from database version 14.22 (Ubuntu 14.22-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.22 (Ubuntu 14.22-0ubuntu0.22.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

\unrestrict BtLzRx7eC4vohMnLzcqtm0g5bKa2yAheduVUiOpiqt5IsKZFejjuU4hVGqusqQm

--
-- Database "quicksuvidha" dump
--

--
-- PostgreSQL database dump
--

\restrict RSOhGppxo00X18s0IvkKS0xoe9vhax4bTv3NF9RAD53COOAA5hRig0wv0Y8tvFk

-- Dumped from database version 14.22 (Ubuntu 14.22-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.22 (Ubuntu 14.22-0ubuntu0.22.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: quicksuvidha; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE quicksuvidha WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE = 'en_US.UTF-8';


ALTER DATABASE quicksuvidha OWNER TO postgres;

\unrestrict RSOhGppxo00X18s0IvkKS0xoe9vhax4bTv3NF9RAD53COOAA5hRig0wv0Y8tvFk
\connect quicksuvidha
\restrict RSOhGppxo00X18s0IvkKS0xoe9vhax4bTv3NF9RAD53COOAA5hRig0wv0Y8tvFk

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: BookingStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."BookingStatus" AS ENUM (
    'pending',
    'confirmed',
    'in_progress',
    'completed',
    'cancelled'
);


ALTER TYPE public."BookingStatus" OWNER TO postgres;

--
-- Name: NotificationType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."NotificationType" AS ENUM (
    'booking_created',
    'booking_confirmed',
    'booking_cancelled',
    'payment_completed',
    'review_received',
    'system_notification'
);


ALTER TYPE public."NotificationType" OWNER TO postgres;

--
-- Name: PaymentMethod; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."PaymentMethod" AS ENUM (
    'card',
    'cash',
    'wallet',
    'upi'
);


ALTER TYPE public."PaymentMethod" OWNER TO postgres;

--
-- Name: PaymentStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."PaymentStatus" AS ENUM (
    'pending',
    'completed',
    'failed',
    'refunded'
);


ALTER TYPE public."PaymentStatus" OWNER TO postgres;

--
-- Name: RoomType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."RoomType" AS ENUM (
    'one_bhk',
    'two_bhk',
    'three_bhk',
    'four_bhk',
    'villa',
    'penthouse',
    'studio',
    'other'
);


ALTER TYPE public."RoomType" OWNER TO postgres;

--
-- Name: UserRole; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."UserRole" AS ENUM (
    'customer',
    'provider',
    'admin'
);


ALTER TYPE public."UserRole" OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO postgres;

--
-- Name: bookings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bookings (
    id text NOT NULL,
    customer_id text NOT NULL,
    provider_id text NOT NULL,
    service_id text NOT NULL,
    scheduled_at timestamp(3) without time zone NOT NULL,
    status public."BookingStatus" DEFAULT 'pending'::public."BookingStatus" NOT NULL,
    address jsonb NOT NULL,
    total_amount double precision NOT NULL,
    special_instructions text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.bookings OWNER TO postgres;

--
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id text NOT NULL,
    name text NOT NULL,
    description text,
    icon text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    "order" integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    id text NOT NULL,
    user_id text NOT NULL,
    title text NOT NULL,
    message text NOT NULL,
    type public."NotificationType" NOT NULL,
    is_read boolean DEFAULT false NOT NULL,
    data jsonb,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    id text NOT NULL,
    booking_id text NOT NULL,
    amount double precision NOT NULL,
    status public."PaymentStatus" DEFAULT 'pending'::public."PaymentStatus" NOT NULL,
    payment_method public."PaymentMethod" NOT NULL,
    transaction_id text,
    gateway_data jsonb,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- Name: provider_service_price_lists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.provider_service_price_lists (
    id text NOT NULL,
    service_id text NOT NULL,
    provider_id text NOT NULL,
    price double precision NOT NULL,
    process text,
    tools_used text,
    date_time_to_add timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    duration text,
    name text
);


ALTER TABLE public.provider_service_price_lists OWNER TO postgres;

--
-- Name: providers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.providers (
    id text NOT NULL,
    user_id text NOT NULL,
    bio text,
    avg_rating double precision DEFAULT 0 NOT NULL,
    availability jsonb,
    is_approved boolean DEFAULT false NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    provider_category text[] DEFAULT ARRAY[]::text[],
    address text
);


ALTER TABLE public.providers OWNER TO postgres;

--
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    id text NOT NULL,
    booking_id text NOT NULL,
    rating integer NOT NULL,
    comment text,
    given_by_user_id text NOT NULL,
    received_user_id text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- Name: room_rentals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.room_rentals (
    id text NOT NULL,
    user_id text NOT NULL,
    month_rent_amount double precision NOT NULL,
    room_type public."RoomType" NOT NULL,
    location text NOT NULL,
    address text NOT NULL,
    city text NOT NULL,
    state text NOT NULL,
    postal_code text NOT NULL,
    rooms_images text[],
    extra_info text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.room_rentals OWNER TO postgres;

--
-- Name: services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.services (
    id text NOT NULL,
    provider_id text NOT NULL,
    subcategory_id text NOT NULL,
    custom_price double precision,
    description text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    duration text,
    image text,
    "showServiceOnTop" boolean DEFAULT false NOT NULL,
    "isStartAtEnabled" boolean DEFAULT false NOT NULL,
    "isPriceTypeSqFit" boolean DEFAULT false NOT NULL
);


ALTER TABLE public.services OWNER TO postgres;

--
-- Name: subcategories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subcategories (
    id text NOT NULL,
    category_id text NOT NULL,
    name text NOT NULL,
    duration integer NOT NULL,
    base_price double precision NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.subcategories OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id text NOT NULL,
    name text NOT NULL,
    email text NOT NULL,
    phone_number text NOT NULL,
    password_hash text NOT NULL,
    role public."UserRole" NOT NULL,
    profile_image text,
    is_verified boolean DEFAULT false NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    aadhar_card_img_back text,
    aadhar_card_img_front text,
    qr_code_image text
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
2734555e-1946-4fcb-b2c9-e3ae96502e40	7073a492fb5958739d025fead6364d9185e64a6d94303504ef4a32944ff2c2fc	2026-04-20 07:02:37.985404+00	20250721155228_init	\N	\N	2026-04-20 07:02:37.867444+00	1
cff519f7-6e0c-4d8b-ad67-846b1c233dc4	aada338508cc79029363784524ea9a87e8c7dedc4c4f91de91fb27c1c8738ec8	2026-04-20 07:02:37.991566+00	20251026111330_add_image_column	\N	\N	2026-04-20 07:02:37.988088+00	1
951e16f6-7f60-46b4-be2c-9bfe9c41c4a2	792230dd56c1c3e15768c0512ca88c39f8a9a523469a1bf7696a832bb02a47d1	2026-04-20 07:02:37.996307+00	20251123002446_add_order_field_to_category_default	\N	\N	2026-04-20 07:02:37.99285+00	1
045bc209-7ea5-4ff9-86fa-4cb460a1cc07	e03bb6994f6d258b31de33518595ff6d69fdb9834a9a0345d45f54d54dbfb52c	2026-04-20 07:02:38.013496+00	20251123180653_add_settings_model	\N	\N	2026-04-20 07:02:37.997704+00	1
75ff5f92-d752-4281-86da-f17a7d58d0b4	81ab257db139fcc4ed27c6ddfea4cac75037b83b51364142394cdb945e7119f8	2026-04-20 07:02:38.02631+00	20251204061708_init	\N	\N	2026-04-20 07:02:38.015041+00	1
0120c39d-a8b9-4f2c-8955-94a58432f3a6	01661c118224ecf4605f71b5f6cf631ac969b85012f8986dbe3b3d6dd5de6155	2026-04-20 07:02:38.030982+00	20251205075917_add_show_service_on_top	\N	\N	2026-04-20 07:02:38.02758+00	1
99432176-8325-4874-a015-d7dd7a721d29	069de30dd8a22e19428024485e5162091f0bbbb941a751aa5ced7e76c5f2db00	2026-04-20 07:02:38.051417+00	20251227055409_init	\N	\N	2026-04-20 07:02:38.032258+00	1
2232275f-7a81-40c5-8233-87398ec96cf3	01ddca1206cf84de8c3de2a4083558b3f5bf16ecfb31438515da2930a1d0b5d0	2026-04-20 07:02:38.064107+00	20260108074018_init	\N	\N	2026-04-20 07:02:38.052779+00	1
f1f5e797-6251-4187-add9-609ed58009a4	4014320826784c294b28b2c1094d0aed879d9cc57d1e6d330ef87ceebdc5ff9e	2026-04-20 07:02:38.068872+00	20260110121210_add_service_attributes	\N	\N	2026-04-20 07:02:38.06549+00	1
fa738aa5-6d01-4c0b-a40b-edec73b9674e	7998bc348d9fe99a4eab5ff3edfb411132ef3989b8d0e8c9a099e75a3c90b6f9	2026-04-20 07:02:38.073271+00	20260131102846_add_user_image_fields	\N	\N	2026-04-20 07:02:38.070159+00	1
c8e535ef-7119-4a24-b4a1-14445acc0eb1	7c33145871f5df538bcad131f9bb9137db9ca1bbff4e51286ab59ab11bc11867	2026-04-20 07:02:38.078198+00	20260226110407_add_name_duration_to_price_list	\N	\N	2026-04-20 07:02:38.075229+00	1
01e7c82c-baa4-4287-84de-c21e9b045387	8164fbd28286f7c27599a620e99eaae302230d72edbe55ab01b42d5c29debace	2026-04-20 07:02:38.082429+00	20260320071941_add_provider_category	\N	\N	2026-04-20 07:02:38.079316+00	1
6da9a965-0493-48c1-bdc0-ac704b9f7476	eddebfeb0ecc13ad0ebaa67d0325ca9ea6d99ce7fca673af404de6737365ad4b	2026-04-20 07:02:38.087409+00	20260321093116_add_address_to_provider	\N	\N	2026-04-20 07:02:38.084489+00	1
\.


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bookings (id, customer_id, provider_id, service_id, scheduled_at, status, address, total_amount, special_instructions, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, name, description, icon, created_at, updated_at, "order") FROM stdin;
c92a75e1-67a1-417b-b6cc-0cf28a06a005	AC Services	ac new services	ac.svg	2026-04-20 07:44:26.643	2026-04-20 07:44:26.643	0
6212371b-7049-449f-93cf-2b2ee6ee8764	Plumber	sdkl	plumber.svg	2026-04-20 07:45:05.101	2026-04-20 07:45:05.101	0
069bd2b5-b927-4831-9b81-40af3656b62a	Electrician	asdf	electrician	2026-04-20 07:45:30.147	2026-04-20 07:45:30.147	0
293acd77-5aeb-4b54-a3e7-ba93f0e67ad4	Carpenter	carpenter	carpenter	2026-04-20 07:46:02.181	2026-04-20 07:46:02.181	0
175cce9e-dd0e-4383-acef-82996c280bf4	Painter	painter	painter.svg	2026-04-20 07:46:37.85	2026-04-20 07:46:37.85	0
47f5d65f-883f-494c-930f-3d9cf6a77b8c	Cleaning	clea	cleaning	2026-04-20 10:27:34.625	2026-04-20 10:27:34.625	0
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (id, user_id, title, message, type, is_read, data, created_at) FROM stdin;
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (id, booking_id, amount, status, payment_method, transaction_id, gateway_data, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: provider_service_price_lists; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.provider_service_price_lists (id, service_id, provider_id, price, process, tools_used, date_time_to_add, duration, name) FROM stdin;
\.


--
-- Data for Name: providers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.providers (id, user_id, bio, avg_rating, availability, is_approved, created_at, updated_at, provider_category, address) FROM stdin;
abe49d58-62a1-4bb3-b63e-518faafa69d0	0319e436-2967-4049-ba00-780ff8eae9ba		0	null	f	2026-04-20 07:43:23.154	2026-04-20 07:43:23.154	{}	\N
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (id, booking_id, rating, comment, given_by_user_id, received_user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: room_rentals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.room_rentals (id, user_id, month_rent_amount, room_type, location, address, city, state, postal_code, rooms_images, extra_info, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.services (id, provider_id, subcategory_id, custom_price, description, is_active, created_at, updated_at, duration, image, "showServiceOnTop", "isStartAtEnabled", "isPriceTypeSqFit") FROM stdin;
72b7aab3-294d-45f3-be21-366d284268ec	abe49d58-62a1-4bb3-b63e-518faafa69d0	0fa50ef0-82cc-4982-8785-f43bd2442b48	2499	Door handle Installtion	t	2026-04-20 09:58:28.503	2026-04-20 09:58:28.503	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679106000-946174878.jpg	f	f	f
0f286427-657d-4c0c-871e-38b803d07201	abe49d58-62a1-4bb3-b63e-518faafa69d0	0fa50ef0-82cc-4982-8785-f43bd2442b48	3999	Door Hinges Replacement	t	2026-04-20 09:59:22.819	2026-04-20 09:59:22.819	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679159502-158243833.jpg	f	f	f
ae373d3c-44df-4815-9ba0-c9fa5136ff68	abe49d58-62a1-4bb3-b63e-518faafa69d0	dfd90cd5-6ba3-4368-b013-a08ea98d086e	1499	Unfurnished 3 BHK	t	2026-04-20 09:43:59.85	2026-04-21 10:33:17.408	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678236543-583617510.webp	f	f	f
88e8c6c8-7f1a-4701-8651-7e6d25014309	abe49d58-62a1-4bb3-b63e-518faafa69d0	dfd90cd5-6ba3-4368-b013-a08ea98d086e	899	Unfurnished 1 BHK	t	2026-04-20 09:42:56.115	2026-04-20 09:42:56.115	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678173692-926130790.jpg	f	f	f
62e609a4-ec85-414b-acc6-bf22deaf2195	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	799	Furnished 2 BHK	t	2026-04-20 09:46:15.864	2026-04-20 09:46:15.864	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678373147-302854537.jpg	f	f	f
5b9e4d3f-4036-4a73-a06c-9f7622440fe4	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	899	Furnished 3 BHK	t	2026-04-20 09:47:10.465	2026-04-20 09:47:10.465	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678427805-819742587.jpg	f	f	f
cb7f1782-fb94-4a4e-a77c-0657770d04e0	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	899	Terrace WaterProffing Paint	t	2026-04-20 09:47:50.485	2026-04-20 09:47:50.485	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678468009-597179523.jpg	f	f	f
28a7ce05-0602-44e1-b52b-fd7a64d73abf	abe49d58-62a1-4bb3-b63e-518faafa69d0	fe6a0403-5ea3-44d2-b83a-23c3e2cd63b7	899	Stain Resistent Kitchen Paint	t	2026-04-20 09:49:58.543	2026-04-20 09:49:58.543	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678596146-865258053.avif	f	f	f
0ea0c464-33ad-40c8-b9ad-5cf5b724e1ba	abe49d58-62a1-4bb3-b63e-518faafa69d0	fe6a0403-5ea3-44d2-b83a-23c3e2cd63b7	1199	Bathroom Door Painting	t	2026-04-20 09:51:27.14	2026-04-20 09:51:27.14	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678684812-611210368.webp	f	f	f
9899d965-9144-4689-b9f7-5dcdc23e4f3d	abe49d58-62a1-4bb3-b63e-518faafa69d0	fe6a0403-5ea3-44d2-b83a-23c3e2cd63b7	1199	Balcony Door Paint	t	2026-04-20 09:52:34.436	2026-04-20 09:52:34.436	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678752029-426821355.jpg	f	f	f
35f0fb80-14f8-4930-8f42-d13adae2041b	abe49d58-62a1-4bb3-b63e-518faafa69d0	fe6a0403-5ea3-44d2-b83a-23c3e2cd63b7	499	Balcony texture painting	t	2026-04-20 09:53:19.293	2026-04-20 09:53:19.293	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678796425-251278288.webp	f	f	f
4b45c95e-1732-4293-9cc2-d9e0d71f2a35	abe49d58-62a1-4bb3-b63e-518faafa69d0	0fa50ef0-82cc-4982-8785-f43bd2442b48	499	Door Installation (Wooden)	t	2026-04-20 09:56:38.62	2026-04-20 09:56:38.62	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678996463-571608009.webp	f	f	f
c291b7bb-3dc4-41ed-a12d-d7b5071fed01	abe49d58-62a1-4bb3-b63e-518faafa69d0	0fa50ef0-82cc-4982-8785-f43bd2442b48	599	Door Lock Installation	t	2026-04-20 09:57:40.597	2026-04-20 09:57:40.597	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679058220-759759334.jpg	f	f	f
729760f8-8571-4f06-8741-090e011e6bbc	abe49d58-62a1-4bb3-b63e-518faafa69d0	5e8a9f7f-3a44-4f0c-ac44-0b7c5af4789b	2999	Cupboard Hinges Repair	t	2026-04-20 10:00:29.065	2026-04-20 10:00:29.065	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679226531-61928478.webp	f	f	f
375a1b7a-91bb-4558-a9be-dd05e06e8a9b	abe49d58-62a1-4bb3-b63e-518faafa69d0	5e8a9f7f-3a44-4f0c-ac44-0b7c5af4789b	2999	Sliding wardrobe installation	t	2026-04-20 10:02:35.799	2026-04-20 10:02:35.799	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679353411-451534326.webp	f	f	f
b170ebd0-ffd7-4e2d-af39-3dab2825fe6f	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	899	Walls Painting	t	2026-04-20 09:44:42.156	2026-04-21 10:33:18.512	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678279599-33965378.jpg	f	f	f
af284320-b494-48c7-9850-dcb749073142	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	899	Furnished 1 BHK	t	2026-04-20 09:45:31.148	2026-04-21 10:33:19.546	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678328715-388533799.jpeg	f	f	f
6c16ed4b-d4f9-47bf-9288-15a938ebf477	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	799	Interior Wall Painting	t	2026-04-20 09:48:34.516	2026-04-21 10:33:23.013	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678510499-568281735.webp	f	f	f
9db94aed-2386-48aa-9a52-e5ad867ed1b4	abe49d58-62a1-4bb3-b63e-518faafa69d0	fe6a0403-5ea3-44d2-b83a-23c3e2cd63b7	899	Kitchen Repairing	t	2026-04-20 09:49:16.258	2026-04-21 10:33:24.036	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678553521-622195694.jpg	f	f	f
89e86ad3-f4e3-4ed8-aae3-f31d6f2b226d	abe49d58-62a1-4bb3-b63e-518faafa69d0	0fa50ef0-82cc-4982-8785-f43bd2442b48	799	Main Door Polishing	t	2026-04-20 09:57:11.852	2026-04-21 10:35:49.73	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679029609-271651518.webp	f	f	f
18297d0b-881d-4e0d-bfeb-f9a99459c5dc	abe49d58-62a1-4bb3-b63e-518faafa69d0	fe6a0403-5ea3-44d2-b83a-23c3e2cd63b7	499	Anti-Fungal Ceiliing Paint	t	2026-04-20 09:50:42.875	2026-04-21 10:33:27.209	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678640667-7995027.jpg	f	f	f
9d0795de-03de-4231-9008-a5b8d57c2ec7	abe49d58-62a1-4bb3-b63e-518faafa69d0	fe6a0403-5ea3-44d2-b83a-23c3e2cd63b7	499	Balcony Wall Paint	t	2026-04-20 09:52:03.146	2026-04-20 10:25:53.76	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678719900-766784788.jpg	f	f	f
f8f2eb13-fc06-49dd-a12f-fd783481c8fe	abe49d58-62a1-4bb3-b63e-518faafa69d0	0fa50ef0-82cc-4982-8785-f43bd2442b48	3999	Door Stop Installation	t	2026-04-20 09:59:50.514	2026-04-21 10:35:51.106	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679187456-654908356.png	f	f	f
9d0791a5-8a12-44b2-a602-9b8276da2a2c	abe49d58-62a1-4bb3-b63e-518faafa69d0	5e8a9f7f-3a44-4f0c-ac44-0b7c5af4789b	2999	Drawer Channel Installation	t	2026-04-20 10:01:51.918	2026-04-21 10:42:27.293	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679309626-731892397.webp	f	t	f
9785d149-004c-4659-a1d8-fc32e543ea27	abe49d58-62a1-4bb3-b63e-518faafa69d0	dfd90cd5-6ba3-4368-b013-a08ea98d086e	799	Interior Wall painting	t	2026-04-20 09:41:09.411	2026-04-21 10:33:14.627	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678065425-585177425.jpg	f	t	f
3649dfc0-9ccf-49ba-84ca-5cd1d7d9528c	abe49d58-62a1-4bb3-b63e-518faafa69d0	5e8a9f7f-3a44-4f0c-ac44-0b7c5af4789b	2999	Handle/Fittings Replacement	t	2026-04-20 10:03:10.784	2026-04-20 10:03:10.784	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679388048-171331999.jpg	f	f	f
a39aea17-d73c-4cab-92a7-b9c9a5922e19	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	2999	Wooden Joint Fixing	t	2026-04-20 10:06:47.747	2026-04-20 10:06:47.747	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679604980-429973944.webp	f	f	f
dc2c983d-2995-4cf0-8cbc-4d890aee65df	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	2999	Dining Table Repair	t	2026-04-20 10:08:06.952	2026-04-20 10:08:06.952	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679684640-759907157.jpg	f	f	f
365afc84-5307-4af2-9021-c8a12f9f4fe3	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	2999	Custom TV Frame	t	2026-04-20 10:08:56.783	2026-04-20 10:08:56.783	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679734492-796162147.webp	f	f	f
8d704c84-7c61-4f0b-8423-0c68c0a4f75c	abe49d58-62a1-4bb3-b63e-518faafa69d0	9dc49a43-4cdd-4fb6-bfcc-43a1361678b0	699	Custom Bed Making	t	2026-04-20 10:10:24.334	2026-04-20 10:10:24.334	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679820576-225428363.avif	f	f	f
cfc0e449-cd3f-4eb7-9144-95bd8f4af3bf	abe49d58-62a1-4bb3-b63e-518faafa69d0	9dc49a43-4cdd-4fb6-bfcc-43a1361678b0	499	Hydraulic Bed Installation	t	2026-04-20 10:11:09.335	2026-04-20 10:11:09.335	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679865653-528405114.webp	f	f	f
d87f41e4-5a6c-42ab-8997-dd735b67bde6	abe49d58-62a1-4bb3-b63e-518faafa69d0	9dc49a43-4cdd-4fb6-bfcc-43a1361678b0	799	Custom Sofa making	t	2026-04-20 10:12:27.1	2026-04-20 10:12:27.1	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679941663-160840879.jpeg	f	f	f
2a93819a-d300-4bc9-8ab5-406718a0ecdd	abe49d58-62a1-4bb3-b63e-518faafa69d0	edaef1f7-64ca-4d8e-81a6-36fc72092e20	999	Foam-jet AC Service (2 ACs)	t	2026-04-20 10:15:17.786	2026-04-20 10:15:17.786	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680115580-619596159.avif	f	f	f
c8437c87-5593-451c-b5b0-4e16ad2fd2b1	abe49d58-62a1-4bb3-b63e-518faafa69d0	06363a77-5e44-493c-a53a-b14da86a243b	699	Gas Leak Fix	t	2026-04-20 10:18:07.163	2026-04-20 10:18:07.163	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680284731-285063341.webp	f	f	f
e6b429d1-71d9-4854-a6b6-cef600a3ba4a	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	2999	Chair repair	t	2026-04-20 10:05:11.777	2026-04-21 10:35:57.593	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679509529-34870431.jpeg	f	f	f
bf0b50ca-6d25-4b43-8673-19e0a4dcdeb8	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	2999	Custom Table Making	t	2026-04-20 10:06:03.956	2026-04-21 10:35:58.503	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679561530-466379491.webp	f	f	f
25fbee1f-8639-49b3-8f98-e5bc733d6bbe	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	2999	Bookshelf Panel Fixing	t	2026-04-20 10:07:36.236	2026-04-21 10:35:59.88	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679652760-536186154.jpg	f	f	f
8e8c7e7b-43cf-499f-bcda-f3d296d72ac7	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	2999	Modular Custom TV Frame	t	2026-04-20 10:09:34.499	2026-04-21 10:36:01.146	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679772156-859376408.webp	f	f	f
083cc688-a862-4d61-b655-f225fc230a80	abe49d58-62a1-4bb3-b63e-518faafa69d0	9dc49a43-4cdd-4fb6-bfcc-43a1361678b0	799	Sofa Recliner Repair	t	2026-04-20 10:12:59.51	2026-04-21 10:43:31.365	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679976659-522441373.jpg	f	f	f
c427e073-90e0-4bc7-8037-4177b097febd	abe49d58-62a1-4bb3-b63e-518faafa69d0	9dc49a43-4cdd-4fb6-bfcc-43a1361678b0	399	Wooden Cot polishing	t	2026-04-20 10:11:51.268	2026-04-20 10:26:01.701	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679907612-657723837.jpg	t	f	f
fed4c10c-4fc9-4852-b574-ee4adddb3062	abe49d58-62a1-4bb3-b63e-518faafa69d0	edaef1f7-64ca-4d8e-81a6-36fc72092e20	499	Foam jet AC Service	t	2026-04-20 10:14:17.283	2026-04-21 10:46:03.426	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680054579-363878353.webp	f	f	f
4c9ebc9b-a630-4874-acef-1c48c222f60b	abe49d58-62a1-4bb3-b63e-518faafa69d0	5e8a9f7f-3a44-4f0c-ac44-0b7c5af4789b	2999	Cabinet Classic Installtion	t	2026-04-20 10:04:37.048	2026-04-21 10:35:56.709	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679474299-310184002.webp	f	f	f
68929bcf-fe2d-4364-aa3d-6e39378793fb	abe49d58-62a1-4bb3-b63e-518faafa69d0	06363a77-5e44-493c-a53a-b14da86a243b	599	AC Window repair	t	2026-04-20 10:18:40.964	2026-04-21 10:51:01.653	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680318493-482932975.jpg	f	f	f
69c3bfe3-fd09-4330-b88e-214adcec24c3	abe49d58-62a1-4bb3-b63e-518faafa69d0	06363a77-5e44-493c-a53a-b14da86a243b	499	AC Less/No Cooling	t	2026-04-20 10:17:12.63	2026-04-21 10:50:38.315	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680230412-845774824.webp	f	f	f
3dce1678-183d-441a-bf97-31b372a00b81	abe49d58-62a1-4bb3-b63e-518faafa69d0	2f1b76a9-9d2f-4a03-8ba2-bc483b782012	1149	Split AC Installation	t	2026-04-20 10:19:14.487	2026-04-21 10:58:39.735	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680351866-455288476.jpg	f	f	f
3c337bc8-8c84-4b2b-ad3b-f86689193c82	abe49d58-62a1-4bb3-b63e-518faafa69d0	2f1b76a9-9d2f-4a03-8ba2-bc483b782012	799	Window AC Installation	t	2026-04-20 10:19:50.71	2026-04-21 10:58:25.673	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680388488-525779420.webp	f	f	f
fdba6c68-cf6c-4d49-a5ac-558ee95743ac	abe49d58-62a1-4bb3-b63e-518faafa69d0	06363a77-5e44-493c-a53a-b14da86a243b	499	AC Power issue Fixes	t	2026-04-20 10:16:39.999	2026-04-21 10:50:19.649	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680197850-145267697.avif	f	f	f
102e5ac8-87a4-4933-9971-96eb83d200f8	abe49d58-62a1-4bb3-b63e-518faafa69d0	ef5f3bef-0aed-4362-8541-65557e965d3e	499	Washing Machine Installation	t	2026-04-20 10:21:18.701	2026-04-20 10:21:18.701	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680476209-818659465.webp	f	f	f
c4abdfb2-ba66-40cf-93b2-dc758f342c85	abe49d58-62a1-4bb3-b63e-518faafa69d0	ef5f3bef-0aed-4362-8541-65557e965d3e	499	Washing Machine UnInstallation	t	2026-04-20 10:21:47.341	2026-04-20 10:21:47.341	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680504384-208704306.jpg	f	f	f
1c4f2e6d-1708-4293-bc8f-6534cab0bd73	abe49d58-62a1-4bb3-b63e-518faafa69d0	0f340b45-2174-4e33-b4f7-1dec735d0db4	499	TV Installation	t	2026-04-20 10:23:20.598	2026-04-20 10:23:20.598	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680597750-5968842.jpg	f	f	f
de9bb873-268b-42bd-a88d-9c18d4040173	abe49d58-62a1-4bb3-b63e-518faafa69d0	950f3d6d-9603-4043-b048-652313d930df	99	Towel Rod Installation	t	2026-04-21 08:04:43.49	2026-04-21 08:04:43.49	30 min 	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776758671998-689926202.jpg	f	f	f
51ea5e9c-f7b1-44b3-9d25-a71a4590622f	abe49d58-62a1-4bb3-b63e-518faafa69d0	2f1b76a9-9d2f-4a03-8ba2-bc483b782012	599	Window AC Unistallation	t	2026-04-20 10:20:47.837	2026-04-21 10:53:13.247	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680445521-195500906.webp	f	f	f
0b458074-eb58-4d42-9382-84528292620f	abe49d58-62a1-4bb3-b63e-518faafa69d0	0f340b45-2174-4e33-b4f7-1dec735d0db4	499	Tv Checkup	t	2026-04-20 10:22:50.592	2026-04-21 09:56:13.864	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680567541-416342759.jpg	f	f	f
aaaac0bf-99d7-4e0b-9966-e11eaf60b827	abe49d58-62a1-4bb3-b63e-518faafa69d0	c3756cc8-1b7e-4379-9a6b-5035a36fc48c	499	Geyser Installation	t	2026-04-20 10:24:26.919	2026-04-21 09:56:15.413	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680663619-854310276.webp	f	f	f
cf84c6d2-b396-448c-b40d-8c6a24c47e51	abe49d58-62a1-4bb3-b63e-518faafa69d0	0f340b45-2174-4e33-b4f7-1dec735d0db4	499	TV Unistallation	t	2026-04-20 10:23:48.492	2026-04-21 09:56:16.912	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680625878-107640294.avif	f	f	f
d4016486-a874-4072-ac27-10cb5cb6e115	abe49d58-62a1-4bb3-b63e-518faafa69d0	dfd90cd5-6ba3-4368-b013-a08ea98d086e	799	Unfurnished 2 BHK	t	2026-04-20 09:43:27.199	2026-04-21 10:33:16.044	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776678204733-696620345.jpeg	f	f	f
ebd25025-deee-4f25-918b-1fdbc449eba4	abe49d58-62a1-4bb3-b63e-518faafa69d0	c3756cc8-1b7e-4379-9a6b-5035a36fc48c	499	Geyser Unistallation	t	2026-04-20 10:24:58.674	2026-04-21 09:56:18.786	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680696233-518997018.png	f	f	f
ef6f1afa-6e5b-4dd6-9540-d389420582af	abe49d58-62a1-4bb3-b63e-518faafa69d0	c3756cc8-1b7e-4379-9a6b-5035a36fc48c	499	Geyser Service	t	2026-04-20 10:25:32.293	2026-04-21 09:56:19.863	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680730010-65137500.jpg	f	f	f
ea6e421d-7bd1-40cc-a934-8aea009853d5	abe49d58-62a1-4bb3-b63e-518faafa69d0	950f3d6d-9603-4043-b048-652313d930df	99	Bathroom Accessory Installation	t	2026-04-21 08:03:18.984	2026-04-21 08:03:18.984	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776758580752-235753186.webp	f	f	f
3b2d02ed-96de-44eb-8057-7bf26676db3e	abe49d58-62a1-4bb3-b63e-518faafa69d0	950f3d6d-9603-4043-b048-652313d930df	499	Shower Installation	t	2026-04-21 08:05:32.504	2026-04-21 08:05:32.504	50 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776758723969-207806010.jpg	f	f	f
b8a9fb8f-2481-4a63-9b88-0a02bfa7e02b	abe49d58-62a1-4bb3-b63e-518faafa69d0	950f3d6d-9603-4043-b048-652313d930df	99	Bathroom Mirror Installation	t	2026-04-21 08:06:03.89	2026-04-21 08:06:03.89	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776758759818-920933370.webp	f	f	f
171f9acd-ac7d-4cea-b50e-5f4eb4b389a8	abe49d58-62a1-4bb3-b63e-518faafa69d0	950f3d6d-9603-4043-b048-652313d930df	99	Liquid Soap Tray Installation	t	2026-04-21 08:06:57.278	2026-04-21 08:06:57.278	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776758812131-6643600.webp	f	f	f
87f7dc33-c08f-4bcb-9385-cc4d759f9769	abe49d58-62a1-4bb3-b63e-518faafa69d0	8d69806f-9086-4408-a44e-ed086275189f	99	Tap Repairs	t	2026-04-21 08:07:50.784	2026-04-21 08:07:50.784	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776758866043-616592262.webp	f	f	f
6cf90ce8-f0b9-43d5-8456-141125245c57	abe49d58-62a1-4bb3-b63e-518faafa69d0	8d69806f-9086-4408-a44e-ed086275189f	199	Water Mixer Tap Repair	t	2026-04-21 08:08:48.284	2026-04-21 08:08:48.284	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776758924401-865601606.webp	f	f	f
97d41bf1-94db-43fe-8b2c-a98593ddf7f2	abe49d58-62a1-4bb3-b63e-518faafa69d0	8d69806f-9086-4408-a44e-ed086275189f	99	Tap Installation	t	2026-04-21 08:09:34.788	2026-04-21 08:09:34.788	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776758969601-932545229.avif	f	f	f
934c87dd-08cf-4ab6-9384-3f081e4694eb	abe49d58-62a1-4bb3-b63e-518faafa69d0	8d69806f-9086-4408-a44e-ed086275189f	99	Water Nozzle Installation	t	2026-04-21 08:10:20.566	2026-04-21 08:10:20.566	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776759016077-967883446.jpg	f	f	f
d1d739b6-29a5-41fd-af69-9f4008c9a968	abe49d58-62a1-4bb3-b63e-518faafa69d0	8d69806f-9086-4408-a44e-ed086275189f	99	Tap Replacement	t	2026-04-21 08:11:04.667	2026-04-21 08:11:04.667	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776759059285-395051049.jpg	f	f	f
42060b60-0cdd-4cc9-addd-96144335ae00	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	199	Toilet Seat Replacement	t	2026-04-21 08:11:40.115	2026-04-21 08:11:40.115	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776759095287-382568144.jpg	f	f	f
d3f053dd-060d-4137-b21a-ca0d11a2c5a5	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	999	Western Toilet Installation	t	2026-04-21 08:51:53.737	2026-04-21 08:51:53.737	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776761507401-798872943.jpg	f	f	f
8a5410ac-1d51-4f1c-83c0-2534c81b4c52	abe49d58-62a1-4bb3-b63e-518faafa69d0	ef5f3bef-0aed-4362-8541-65557e965d3e	499	Washing Machine Service	t	2026-04-20 10:22:08.324	2026-04-21 09:56:12.851	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680525727-810709442.jpg	f	f	f
26ec25ee-5b9e-4dec-a8af-679fb517b998	abe49d58-62a1-4bb3-b63e-518faafa69d0	5e8a9f7f-3a44-4f0c-ac44-0b7c5af4789b	2999	Cupboard Lock Installation	t	2026-04-20 10:03:51.01	2026-04-21 10:35:55.726	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776679428437-899422229.webp	f	f	f
ccabed13-e624-4599-b16b-12d368e14808	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	700	Indian Toilet Installation	t	2026-04-21 08:52:53.891	2026-04-21 08:52:53.891	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776761570089-745243759.webp	f	f	f
ae4cf720-a8bc-4939-be2c-386d82857052	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	199	Toilet Blockage Removal	t	2026-04-21 08:53:42.551	2026-04-21 08:53:42.551	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776761617961-851285039.jpg	f	f	f
eba49525-a908-4466-94ec-ff4192bd3a4b	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	249	Flush Tank Repair/Installation	t	2026-04-21 08:54:52.177	2026-04-21 08:54:52.177	50 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776761686704-495391204.webp	f	f	f
3f3e5ae9-c6d0-417d-91b2-f45a0aa6d4f7	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	199	Toilet Deep Repair	t	2026-04-21 08:55:52.769	2026-04-21 08:55:52.769	50 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776761742911-767384744.jpg	f	f	f
58ccf348-fc16-43b8-81b9-76b8b0396c44	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	199	Jet Spray Installation	t	2026-04-21 08:58:38.572	2026-04-21 08:58:38.572	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776761911904-290756022.jpg	f	f	f
e009ca15-9e7c-4b19-844d-16b31b51a661	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	999	Western Toilet Repair	t	2026-04-21 08:59:23.219	2026-04-21 08:59:23.219	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776761958065-150923377.webp	f	f	f
fc4d188d-59c2-4fd8-8e0d-85f1d3b83e44	abe49d58-62a1-4bb3-b63e-518faafa69d0	b769d502-51ec-4da8-8b5e-bca48a2e1814	299	Wash Basin Installation	t	2026-04-21 09:10:45.168	2026-04-21 09:10:45.168	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776762642576-104693441.webp	f	f	f
d993bfb6-229c-42c4-b16e-690b93d8e44e	abe49d58-62a1-4bb3-b63e-518faafa69d0	b769d502-51ec-4da8-8b5e-bca48a2e1814	99	Waste Pipe Replacement	t	2026-04-21 09:12:02.175	2026-04-21 09:12:02.175	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776762719749-178450771.jpg	f	f	f
d906fa53-ffca-4a38-8649-5f1fffb230a4	abe49d58-62a1-4bb3-b63e-518faafa69d0	b769d502-51ec-4da8-8b5e-bca48a2e1814	499	Water Tank Cleaning	t	2026-04-21 09:12:38.839	2026-04-21 09:12:38.839	1:30	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776762756300-726149431.jpg	f	f	f
15d1fecf-ec5a-4acb-9781-25dd1288f323	abe49d58-62a1-4bb3-b63e-518faafa69d0	b769d502-51ec-4da8-8b5e-bca48a2e1814	499	Water Tank Installation	t	2026-04-21 09:13:26.347	2026-04-21 09:13:26.347	2 hour	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776762804122-396737230.webp	f	f	f
2d899192-08b4-412a-ae40-ec8e06c367ed	abe49d58-62a1-4bb3-b63e-518faafa69d0	551a5025-4c1b-425b-9546-8c464d8ca6d5	99	Switch & Socket Installation	t	2026-04-21 09:14:58.509	2026-04-21 09:14:58.509	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776762896304-37248298.webp	f	f	f
28807bd9-ace5-46e5-91a3-59ae84b57ad9	abe49d58-62a1-4bb3-b63e-518faafa69d0	551a5025-4c1b-425b-9546-8c464d8ca6d5	99	Power Socket Installation 	t	2026-04-21 09:15:48.683	2026-04-21 09:15:48.683	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776762937780-569657617.jpg	f	f	f
24f79e03-a148-4f9e-9ce9-8bdff3945a58	abe49d58-62a1-4bb3-b63e-518faafa69d0	551a5025-4c1b-425b-9546-8c464d8ca6d5	99	Modular Switch Installation	t	2026-04-21 09:16:22.422	2026-04-21 09:16:22.422	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776762979886-704028182.webp	f	f	f
45725880-e5d5-4166-b0a1-62d12125c198	abe49d58-62a1-4bb3-b63e-518faafa69d0	551a5025-4c1b-425b-9546-8c464d8ca6d5	149	Smart Appliance Controller Setup	t	2026-04-21 09:17:26.085	2026-04-21 09:17:26.085	50 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763043223-529124453.webp	f	f	f
59531f5a-8177-4fcc-8a25-1766c3e2501e	abe49d58-62a1-4bb3-b63e-518faafa69d0	551a5025-4c1b-425b-9546-8c464d8ca6d5	99	Switchboard Replacement	t	2026-04-21 09:18:14.424	2026-04-21 09:18:14.424	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763092177-332399761.webp	f	f	f
9ea7010e-fa00-4381-93b1-d424405e59be	abe49d58-62a1-4bb3-b63e-518faafa69d0	88efa5b5-4684-45d1-b3d5-f5983f575fd9	199	Ceiling Fan Installation	t	2026-04-21 09:19:03.067	2026-04-21 09:19:03.067	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763139677-354766179.jpeg	f	f	f
53ffcd6d-931d-47b1-ad99-f65f22f21f29	abe49d58-62a1-4bb3-b63e-518faafa69d0	88efa5b5-4684-45d1-b3d5-f5983f575fd9	99	Fan Regulator Repair/Replacement	t	2026-04-21 09:19:57.529	2026-04-21 09:19:57.529	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763195284-266065805.webp	f	f	f
87c816bc-d06a-4850-8846-a9024f6ae6ec	abe49d58-62a1-4bb3-b63e-518faafa69d0	88efa5b5-4684-45d1-b3d5-f5983f575fd9	199	Ceiling Fan Repair	t	2026-04-21 09:21:24.638	2026-04-21 09:21:24.638	50 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763282020-523747511.webp	f	f	f
27d0d9cd-87e7-474b-83ea-293a17839e4c	abe49d58-62a1-4bb3-b63e-518faafa69d0	88efa5b5-4684-45d1-b3d5-f5983f575fd9	249	Wall Fan Installation	t	2026-04-21 09:24:45.643	2026-04-21 09:24:45.643	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763483151-823263801.webp	f	f	f
8141c2a0-9385-4de3-9f8b-1bf8e3389648	abe49d58-62a1-4bb3-b63e-518faafa69d0	0b4b43d2-394a-445b-8bc7-bbe3c768d7f0	99	Bulb/Tube Light Holder Installation	t	2026-04-21 09:25:38.989	2026-04-21 09:25:38.989	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763536739-844768083.webp	f	f	f
6467b248-0ca4-44b1-9589-7d2c9affc334	abe49d58-62a1-4bb3-b63e-518faafa69d0	0b4b43d2-394a-445b-8bc7-bbe3c768d7f0	99	CFL/LED Light Installation	t	2026-04-21 09:26:19.375	2026-04-21 09:26:19.375	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763577196-433589298.webp	f	f	f
3cb3e4e8-c80d-459b-bdbe-243b228a4e1d	abe49d58-62a1-4bb3-b63e-518faafa69d0	0b4b43d2-394a-445b-8bc7-bbe3c768d7f0	99	Ceiling Light Installation	t	2026-04-21 09:28:24.644	2026-04-21 09:28:24.644	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763702414-128708207.jpeg	f	f	f
4c5bad51-0d0d-4ff0-b02c-4737c97da930	abe49d58-62a1-4bb3-b63e-518faafa69d0	cd9a76a8-7127-407a-bb66-893515d6018d	5	New External Wiring (per 5m)	t	2026-04-21 09:29:42.841	2026-04-21 09:29:42.841	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763780309-904235343.jpeg	f	f	f
08a294f6-df9d-4f0f-b7d3-c04e534cdb71	abe49d58-62a1-4bb3-b63e-518faafa69d0	cd9a76a8-7127-407a-bb66-893515d6018d	10	Decorative Light Installation (per 6m)	t	2026-04-21 09:30:40.847	2026-04-21 09:30:40.847	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763837703-392053357.jpeg	f	f	f
3faf4aa1-5c95-428f-ad29-432a579a18fd	abe49d58-62a1-4bb3-b63e-518faafa69d0	cd9a76a8-7127-407a-bb66-893515d6018d	10	Decorative Light Uninstallation (per 5m)	t	2026-04-21 09:31:15.734	2026-04-21 09:31:15.734	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763873495-145926159.avif	f	f	f
d2adbd81-c730-401d-b214-62d2ad663020	abe49d58-62a1-4bb3-b63e-518faafa69d0	34f8629d-4a12-4f1d-a0c9-a41df5d6ed36	199	Geyser Installation	t	2026-04-21 09:32:05.996	2026-04-21 09:32:05.996	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763923825-762503668.webp	f	f	f
be831efd-b67b-4e8a-9c03-6f47063646df	abe49d58-62a1-4bb3-b63e-518faafa69d0	34f8629d-4a12-4f1d-a0c9-a41df5d6ed36	4000	Wi-Fi CCTV Installation	t	2026-04-21 09:32:53.986	2026-04-21 09:32:53.986	1 hour	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763971520-781955461.jpg	f	f	f
a0fa7c07-fa53-44ee-adb6-28129b910c5e	abe49d58-62a1-4bb3-b63e-518faafa69d0	34f8629d-4a12-4f1d-a0c9-a41df5d6ed36	199	TV Installation 	t	2026-04-21 09:34:20.371	2026-04-21 09:34:20.371	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764057117-174500769.jpg	f	f	f
d460a452-00a0-465d-bc0a-59f6377ecede	abe49d58-62a1-4bb3-b63e-518faafa69d0	34f8629d-4a12-4f1d-a0c9-a41df5d6ed36	149	TV Uninstallation	t	2026-04-21 09:34:50.463	2026-04-21 09:34:50.463	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764087133-966305016.jpg	f	f	f
3136b398-8d52-443f-935e-44b115866691	abe49d58-62a1-4bb3-b63e-518faafa69d0	34f8629d-4a12-4f1d-a0c9-a41df5d6ed36	249	Mixer Grinder Repair	t	2026-04-21 09:35:20.618	2026-04-21 09:35:20.618	50 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764117881-36511766.avif	f	f	f
0b984b24-7f69-4ea5-b1f8-4dcf09c889e4	abe49d58-62a1-4bb3-b63e-518faafa69d0	34f8629d-4a12-4f1d-a0c9-a41df5d6ed36	199	Washing Machine Installation	t	2026-04-21 09:37:32.718	2026-04-21 09:37:32.718	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764249002-995233767.avif	f	f	f
aaf7cb3a-266c-4b40-9f30-9588ac683c96	abe49d58-62a1-4bb3-b63e-518faafa69d0	2b02939a-1951-4e2a-88e9-3c87622764b8	199	Doorbell Repair	t	2026-04-21 09:38:30.541	2026-04-21 09:38:30.541	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764308139-736901024.webp	f	f	f
15683333-8511-4889-b8d6-9a4a1d3902d9	abe49d58-62a1-4bb3-b63e-518faafa69d0	2b02939a-1951-4e2a-88e9-3c87622764b8	149	Doorbell Installation	t	2026-04-21 09:39:35.022	2026-04-21 09:39:35.022	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764370930-39018795.webp	f	f	f
340cb7fd-4314-4552-9f4d-85bd7b024101	abe49d58-62a1-4bb3-b63e-518faafa69d0	e8317bd6-2715-49a1-80bf-08e223c38005	99	Single-Pole MCB Installation	t	2026-04-21 09:40:23.399	2026-04-21 09:40:23.399	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764420048-211663573.webp	f	f	f
9c199009-0977-4a9f-a1dd-de264a7c9d73	abe49d58-62a1-4bb3-b63e-518faafa69d0	bf4439b4-a2cb-4cfb-91c1-e1bd9e6325d8	199	Inverter Installation	t	2026-04-21 09:41:58.018	2026-04-21 09:41:58.018	50 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764513890-899446678.png	f	f	f
002e3b87-0807-461e-bc1d-2af544709468	abe49d58-62a1-4bb3-b63e-518faafa69d0	bf4439b4-a2cb-4cfb-91c1-e1bd9e6325d8	199	Inverter Installation	t	2026-04-21 09:41:59.397	2026-04-21 09:41:59.397	50 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764514605-239828942.png	f	f	f
88fb94a7-1cf5-4d36-ad46-fa9e5b35594d	abe49d58-62a1-4bb3-b63e-518faafa69d0	bf4439b4-a2cb-4cfb-91c1-e1bd9e6325d8	249	Inverter Repair	t	2026-04-21 09:48:26.677	2026-04-21 09:48:26.677	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764903539-629964976.png	f	f	f
01a757d5-e71c-47cf-9489-640a3de3cc70	abe49d58-62a1-4bb3-b63e-518faafa69d0	bf4439b4-a2cb-4cfb-91c1-e1bd9e6325d8	199	Stabilizer Installation	t	2026-04-21 09:47:32.284	2026-04-21 09:49:06.337	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764942179-894145065.png	f	f	f
9f95a44f-a81e-49d4-9fb7-9d3ab556f8ad	abe49d58-62a1-4bb3-b63e-518faafa69d0	edaef1f7-64ca-4d8e-81a6-36fc72092e20	500	AC Service & Repair	t	2026-04-21 09:51:50.501	2026-04-21 09:55:13.536	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765108338-797482892.avif	t	f	f
6733990c-a60d-4c0b-99f1-2dce813c9052	abe49d58-62a1-4bb3-b63e-518faafa69d0	ef5f3bef-0aed-4362-8541-65557e965d3e	199	Washing Machine	t	2026-04-21 09:52:48.389	2026-04-21 09:55:24.095	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765166228-697990598.avif	t	f	f
e4d46441-5ff1-466b-bb7c-53601b80980b	abe49d58-62a1-4bb3-b63e-518faafa69d0	0f340b45-2174-4e33-b4f7-1dec735d0db4	199	Television	t	2026-04-21 09:53:26.789	2026-04-21 09:55:25.902	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765204607-896554965.webp	t	f	f
24a5aea9-d248-4d1e-a200-bafd4d102f3b	abe49d58-62a1-4bb3-b63e-518faafa69d0	c3756cc8-1b7e-4379-9a6b-5035a36fc48c	199	Geyser	t	2026-04-21 09:54:00.531	2026-04-21 09:55:27.025	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765237581-597242889.png	t	f	f
ba15b334-f209-4e82-9f0a-23eae7766e81	abe49d58-62a1-4bb3-b63e-518faafa69d0	ba1b8620-3b6a-46c9-a635-8508b0ad58da	299	Air Cooler	t	2026-04-21 09:54:46.935	2026-04-21 09:55:28.28	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765284213-655451734.webp	t	f	f
a72d8567-298c-4bce-9df4-a2fb1b15312b	abe49d58-62a1-4bb3-b63e-518faafa69d0	950f3d6d-9603-4043-b048-652313d930df	149	Geyser Installation & Repair	t	2026-04-21 10:02:15.345	2026-04-21 10:14:56.379	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765732830-159484631.webp	t	f	f
a72b307d-0ec3-4a6d-80f3-a931b55b19b0	abe49d58-62a1-4bb3-b63e-518faafa69d0	0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	199	Toilet Seat Installation	t	2026-04-21 10:03:20.572	2026-04-21 10:14:57.87	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765797769-512893312.jpg	t	f	f
a7f99e56-f8db-4ed3-b9bd-7059c64b90c5	abe49d58-62a1-4bb3-b63e-518faafa69d0	950f3d6d-9603-4043-b048-652313d930df	99	Complete House Plumbing ( Pipe Fiting)	t	2026-04-21 10:06:09.001	2026-04-21 10:15:09.244	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765966706-731553958.avif	t	f	f
e5d694d4-477e-4afc-9cc2-d4f53c2aac22	abe49d58-62a1-4bb3-b63e-518faafa69d0	e8317bd6-2715-49a1-80bf-08e223c38005	99	MCB/Fuse Replacement	t	2026-04-21 09:40:55.084	2026-04-21 10:21:25.712	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776764453162-715408615.webp	t	f	f
300dc1fa-2185-4b84-ba4a-e3a6bec6080e	abe49d58-62a1-4bb3-b63e-518faafa69d0	b769d502-51ec-4da8-8b5e-bca48a2e1814	249	Water Tank Setup & Repair	t	2026-04-21 10:04:17.427	2026-04-21 10:34:59.735	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765855167-473257779.jpeg	t	t	f
448be3c0-dd79-4fde-a96b-8337cfffe556	abe49d58-62a1-4bb3-b63e-518faafa69d0	950f3d6d-9603-4043-b048-652313d930df	249	Wash Basin Installation & Repair	t	2026-04-21 10:01:00.755	2026-04-21 10:14:54.843	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776765658348-438140764.jpg	t	f	f
f3e205e8-a1fb-4d29-baf5-c68f33dfdb73	abe49d58-62a1-4bb3-b63e-518faafa69d0	551a5025-4c1b-425b-9546-8c464d8ca6d5	149	Switch & Socket Repair	t	2026-04-21 10:17:55.071	2026-04-21 10:20:48.956	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776766672653-63794819.jpg	t	f	f
77ca6684-6ee0-4026-889d-4254a3b31941	abe49d58-62a1-4bb3-b63e-518faafa69d0	34f8629d-4a12-4f1d-a0c9-a41df5d6ed36	500	Camera Repair & Installation 	t	2026-04-21 10:19:28.676	2026-04-21 10:20:52.443	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776766766291-751670192.jpg	t	f	f
851a68b1-d272-40c4-a275-0977b4144e18	abe49d58-62a1-4bb3-b63e-518faafa69d0	88efa5b5-4684-45d1-b3d5-f5983f575fd9	199	Fan Installation 	t	2026-04-21 10:20:09.584	2026-04-21 10:20:53.534	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776766807061-531432101.jpg	t	f	f
7664802a-8a18-4d98-8a9b-610fb3455e20	abe49d58-62a1-4bb3-b63e-518faafa69d0	0b4b43d2-394a-445b-8bc7-bbe3c768d7f0	199	Tube Light Installation	t	2026-04-21 09:27:27.088	2026-04-21 10:21:38.268	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776763643862-320605954.png	t	f	f
24f89718-c884-4053-a0db-1b5ebbd2724c	abe49d58-62a1-4bb3-b63e-518faafa69d0	dfd90cd5-6ba3-4368-b013-a08ea98d086e	99	Room /Wall Painting Consultation	t	2026-04-21 10:25:52.581	2026-04-21 10:32:29.843	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776767149977-691192815.jpg	t	f	f
3c94f85e-8a7e-4b53-a5ed-de949fc5d7cf	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	99	Home Painting Consultation 	t	2026-04-21 10:32:00.503	2026-04-21 10:32:36.294	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776767517697-105642625.webp	t	f	f
0826c2b4-689b-4f0d-924b-4c2e7ef10e81	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	200	Texture Paint Designs	t	2026-04-21 10:27:05.466	2026-04-21 10:34:08.284	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776767222946-364904049.webp	t	f	t
c7afbc11-ad36-4dcf-b9c2-d5d95c1326ff	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	1000	Interior Wall Painting	t	2026-04-21 10:29:21.78	2026-04-21 10:34:29.991	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776767358551-630717084.jpg	t	t	f
9a013e7c-1e47-4140-8c62-288f606f0cb5	abe49d58-62a1-4bb3-b63e-518faafa69d0	72c9a002-33d6-4271-82b9-0b4a0eb0adcf	99	Terrace Waterproofing Paint	t	2026-04-21 10:31:03.551	2026-04-21 10:34:50.651	60 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776767461112-97725249.jpg	t	f	t
ae777ade-d5da-4c98-9784-b459dc77595b	abe49d58-62a1-4bb3-b63e-518faafa69d0	0fa50ef0-82cc-4982-8785-f43bd2442b48	99	Wardrobe Design Consultation 	t	2026-04-21 10:38:01.471	2026-04-21 10:41:57.265	30 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776767877853-958582258.avif	t	f	f
9b1e5a3d-fb53-4996-a2af-f5d28acb8c7e	abe49d58-62a1-4bb3-b63e-518faafa69d0	9dc49a43-4cdd-4fb6-bfcc-43a1361678b0	500	Wooden Door Installation & Repair	t	2026-04-21 10:40:58.457	2026-04-21 10:42:06.125	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776768055780-932210229.jpg	t	t	f
2f25ba3b-f459-4502-957e-843652e65944	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	2000	Tv Panel Installation	t	2026-04-21 10:39:56.376	2026-04-21 10:42:07.505	40 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776767992562-5244201.webp	t	t	f
5924b0ff-7231-42ee-b3ea-3408d634d75c	abe49d58-62a1-4bb3-b63e-518faafa69d0	fc49a6e9-876b-40b0-9aad-c57d569dd996	300	Furniture Polish	t	2026-04-21 10:41:45.81	2026-04-21 10:42:11.989	45 min	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776768103551-308848134.webp	t	t	f
f9e4a3d5-00aa-422a-9901-4b0e5a357dd3	abe49d58-62a1-4bb3-b63e-518faafa69d0	06363a77-5e44-493c-a53a-b14da86a243b	699	Split AC unistallation	t	2026-04-20 10:20:21.164	2026-04-21 10:52:16.038	1 hr	https://storage.googleapis.com/fixymart-c934c.firebasestorage.app/services/images/1776680418632-764021946.jpg	f	f	f
\.


--
-- Data for Name: subcategories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.subcategories (id, category_id, name, duration, base_price, created_at, updated_at) FROM stdin;
edaef1f7-64ca-4d8e-81a6-36fc72092e20	c92a75e1-67a1-417b-b6cc-0cf28a06a005	Service	0	0	2026-04-20 09:16:52.292	2026-04-20 09:16:52.292
06363a77-5e44-493c-a53a-b14da86a243b	c92a75e1-67a1-417b-b6cc-0cf28a06a005	Repair & Gas Refill	0	0	2026-04-20 09:31:06.701	2026-04-20 09:31:06.701
2f1b76a9-9d2f-4a03-8ba2-bc483b782012	c92a75e1-67a1-417b-b6cc-0cf28a06a005	installation/Unistallation	0	0	2026-04-20 09:31:07.312	2026-04-20 09:31:07.312
ef5f3bef-0aed-4362-8541-65557e965d3e	c92a75e1-67a1-417b-b6cc-0cf28a06a005	Washing Machine	0	0	2026-04-20 09:31:17.287	2026-04-20 09:31:17.287
0f340b45-2174-4e33-b4f7-1dec735d0db4	c92a75e1-67a1-417b-b6cc-0cf28a06a005	Television	0	0	2026-04-20 09:31:23.797	2026-04-20 09:31:23.797
c3756cc8-1b7e-4379-9a6b-5035a36fc48c	c92a75e1-67a1-417b-b6cc-0cf28a06a005	Geyser	0	0	2026-04-20 09:31:59.346	2026-04-20 09:31:59.346
ba1b8620-3b6a-46c9-a635-8508b0ad58da	c92a75e1-67a1-417b-b6cc-0cf28a06a005	Air Cooler	0	0	2026-04-20 09:32:05.201	2026-04-20 09:32:05.201
950f3d6d-9603-4043-b048-652313d930df	6212371b-7049-449f-93cf-2b2ee6ee8764	Bathroom Fittings	0	0	2026-04-20 09:32:30.157	2026-04-20 09:32:30.157
8d69806f-9086-4408-a44e-ed086275189f	6212371b-7049-449f-93cf-2b2ee6ee8764	Tap & Mixer	0	0	2026-04-20 09:32:43.851	2026-04-20 09:32:43.851
0bba7b0b-76f7-4db0-bee9-bd2d22b6c122	6212371b-7049-449f-93cf-2b2ee6ee8764	Toilet Services	0	0	2026-04-20 09:33:00.347	2026-04-20 09:33:00.347
b769d502-51ec-4da8-8b5e-bca48a2e1814	6212371b-7049-449f-93cf-2b2ee6ee8764	Water Tank & Sink	0	0	2026-04-20 09:33:18.146	2026-04-20 09:33:18.146
551a5025-4c1b-425b-9546-8c464d8ca6d5	069bd2b5-b927-4831-9b81-40af3656b62a	Switch & Socket	0	0	2026-04-20 09:33:39.967	2026-04-20 09:33:39.967
88efa5b5-4684-45d1-b3d5-f5983f575fd9	069bd2b5-b927-4831-9b81-40af3656b62a	Fan	0	0	2026-04-20 09:33:48.462	2026-04-20 09:33:48.462
0b4b43d2-394a-445b-8bc7-bbe3c768d7f0	069bd2b5-b927-4831-9b81-40af3656b62a	Wall/Ceiling Light	0	0	2026-04-20 09:34:07.156	2026-04-20 09:34:07.156
cd9a76a8-7127-407a-bb66-893515d6018d	069bd2b5-b927-4831-9b81-40af3656b62a	Wiring	0	0	2026-04-20 09:34:15.881	2026-04-20 09:34:15.881
34f8629d-4a12-4f1d-a0c9-a41df5d6ed36	069bd2b5-b927-4831-9b81-40af3656b62a	Appliance	0	0	2026-04-20 09:34:23.542	2026-04-20 09:34:23.542
2b02939a-1951-4e2a-88e9-3c87622764b8	069bd2b5-b927-4831-9b81-40af3656b62a	Doorbell	0	0	2026-04-20 09:34:32.997	2026-04-20 09:34:32.997
bf4439b4-a2cb-4cfb-91c1-e1bd9e6325d8	069bd2b5-b927-4831-9b81-40af3656b62a	Inverter & Stabliser	0	0	2026-04-20 09:35:10.595	2026-04-20 09:35:10.595
e8317bd6-2715-49a1-80bf-08e223c38005	069bd2b5-b927-4831-9b81-40af3656b62a	MCB & Submeter	0	0	2026-04-20 09:35:22.557	2026-04-20 09:35:22.557
0fa50ef0-82cc-4982-8785-f43bd2442b48	293acd77-5aeb-4b54-a3e7-ba93f0e67ad4	Door	0	0	2026-04-20 09:36:09.858	2026-04-20 09:36:09.858
5e8a9f7f-3a44-4f0c-ac44-0b7c5af4789b	293acd77-5aeb-4b54-a3e7-ba93f0e67ad4	Cupboard & Drawer	0	0	2026-04-20 09:36:21.97	2026-04-20 09:36:21.97
fc49a6e9-876b-40b0-9aad-c57d569dd996	293acd77-5aeb-4b54-a3e7-ba93f0e67ad4	Furniture Repair	0	0	2026-04-20 09:36:33.125	2026-04-20 09:36:33.125
9dc49a43-4cdd-4fb6-bfcc-43a1361678b0	293acd77-5aeb-4b54-a3e7-ba93f0e67ad4	Bed & Sofa	0	0	2026-04-20 09:36:41.981	2026-04-20 09:36:41.981
dfd90cd5-6ba3-4368-b013-a08ea98d086e	175cce9e-dd0e-4383-acef-82996c280bf4	Unfurnished Full home	0	0	2026-04-20 09:37:55.411	2026-04-20 09:37:55.411
72c9a002-33d6-4271-82b9-0b4a0eb0adcf	175cce9e-dd0e-4383-acef-82996c280bf4	Furnished Full Home	0	0	2026-04-20 09:38:03.136	2026-04-20 09:38:03.136
fe6a0403-5ea3-44d2-b83a-23c3e2cd63b7	175cce9e-dd0e-4383-acef-82996c280bf4	Kitchen, Bathroom & Balcony	0	0	2026-04-20 09:38:21.166	2026-04-20 09:38:21.166
d5210ee7-25b3-4dd3-bb1e-249f2ee86b51	175cce9e-dd0e-4383-acef-82996c280bf4	Wood	0	0	2026-04-20 09:38:28.105	2026-04-20 09:38:28.105
1e8f7f0f-49e4-48f0-bebd-08bf0845688e	175cce9e-dd0e-4383-acef-82996c280bf4	Metal	0	0	2026-04-20 09:38:31.886	2026-04-20 09:38:31.886
14aa8286-f6eb-4eb1-ae72-8071a0e910d8	47f5d65f-883f-494c-930f-3d9cf6a77b8c	Bathroom Cleaning	0	0	2026-04-20 10:28:52.205	2026-04-20 10:28:52.205
35452a7c-8362-4dac-93e4-2895c43a5343	47f5d65f-883f-494c-930f-3d9cf6a77b8c	Kitchen Cleaning	0	0	2026-04-20 10:29:05.595	2026-04-20 10:29:05.595
813ade99-5534-4708-9314-3a1adfd956f3	47f5d65f-883f-494c-930f-3d9cf6a77b8c	Full Home Cleaning	0	0	2026-04-20 10:29:14.84	2026-04-20 10:29:14.84
20e39062-033d-40f1-8506-89ab0a1f0d5e	47f5d65f-883f-494c-930f-3d9cf6a77b8c	Gym Cleaning	0	0	2026-04-20 10:29:27.56	2026-04-20 10:29:27.56
da046eba-48a9-4b44-9fe3-298d73dfacf4	47f5d65f-883f-494c-930f-3d9cf6a77b8c	Office & Showroom Cleaning	0	0	2026-04-20 10:29:40.895	2026-04-20 10:29:40.895
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, phone_number, password_hash, role, profile_image, is_verified, created_at, updated_at, aadhar_card_img_back, aadhar_card_img_front, qr_code_image) FROM stdin;
a5946a62-f232-44f9-9324-c206a4a60630	Shyam	sv469370@gmail.com	7078939002	$2b$12$kFmHMZMhJ5.gaIfPT3FB/.2p6HXbpHPNEr.CdlZ9oev7RsYp/NlWm	admin	\N	f	2026-04-20 07:37:04.206	2026-04-20 07:37:04.206	\N	\N	\N
0319e436-2967-4049-ba00-780ff8eae9ba	arjun	sv46930@gmail.com	9027442940	$2b$12$ER7rxcTBHv460HeoHHnjYOPFad5HT.KR0H0i87wk6dvOYLQxZzogG	provider	\N	f	2026-04-20 07:43:23.149	2026-04-20 07:43:23.149	\N	\N	\N
23dd0b59-1709-4378-83d4-5e3f2dd1ee19	7078939001	7078939001@quicksuvidha.local	7078939001	$2b$12$O9U1ikuinUkj30SGfbDRt.dCdYqIG.Xk6sRaLmBqFmV646K8Jg8zS	customer	sd	f	2026-04-20 12:57:10.787	2026-04-20 12:57:10.787	\N	\N	\N
\.


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: bookings bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: provider_service_price_lists provider_service_price_lists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.provider_service_price_lists
    ADD CONSTRAINT provider_service_price_lists_pkey PRIMARY KEY (id);


--
-- Name: providers providers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.providers
    ADD CONSTRAINT providers_pkey PRIMARY KEY (id);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


--
-- Name: room_rentals room_rentals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.room_rentals
    ADD CONSTRAINT room_rentals_pkey PRIMARY KEY (id);


--
-- Name: services services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_pkey PRIMARY KEY (id);


--
-- Name: subcategories subcategories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: categories_name_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX categories_name_key ON public.categories USING btree (name);


--
-- Name: providers_user_id_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX providers_user_id_key ON public.providers USING btree (user_id);


--
-- Name: reviews_booking_id_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX reviews_booking_id_key ON public.reviews USING btree (booking_id);


--
-- Name: users_email_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX users_email_key ON public.users USING btree (email);


--
-- Name: users_phone_number_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX users_phone_number_key ON public.users USING btree (phone_number);


--
-- Name: bookings bookings_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bookings bookings_provider_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_provider_id_fkey FOREIGN KEY (provider_id) REFERENCES public.providers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bookings bookings_service_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_service_id_fkey FOREIGN KEY (service_id) REFERENCES public.services(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: payments payments_booking_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: provider_service_price_lists provider_service_price_lists_provider_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.provider_service_price_lists
    ADD CONSTRAINT provider_service_price_lists_provider_id_fkey FOREIGN KEY (provider_id) REFERENCES public.providers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: provider_service_price_lists provider_service_price_lists_service_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.provider_service_price_lists
    ADD CONSTRAINT provider_service_price_lists_service_id_fkey FOREIGN KEY (service_id) REFERENCES public.services(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: providers providers_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.providers
    ADD CONSTRAINT providers_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reviews reviews_booking_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reviews reviews_given_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_given_by_user_id_fkey FOREIGN KEY (given_by_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: reviews reviews_received_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_received_user_id_fkey FOREIGN KEY (received_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: room_rentals room_rentals_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.room_rentals
    ADD CONSTRAINT room_rentals_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: services services_provider_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_provider_id_fkey FOREIGN KEY (provider_id) REFERENCES public.providers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: services services_subcategory_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_subcategory_id_fkey FOREIGN KEY (subcategory_id) REFERENCES public.subcategories(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: subcategories subcategories_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict RSOhGppxo00X18s0IvkKS0xoe9vhax4bTv3NF9RAD53COOAA5hRig0wv0Y8tvFk

--
-- PostgreSQL database cluster dump complete
--

