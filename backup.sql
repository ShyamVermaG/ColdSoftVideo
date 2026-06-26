--
-- PostgreSQL database dump
--

\restrict c1t6RZUM6E68YzgdiFRKjQ2fOJlLCPZiSDb7luy81bxpS4Lbtfl2UYwditSL9dE

-- Dumped from database version 14.23 (Ubuntu 14.23-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.23 (Ubuntu 14.23-0ubuntu0.22.04.1)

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
-- Name: liked_rooms; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.liked_rooms (
    id text NOT NULL,
    user_id text NOT NULL,
    room_id text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.liked_rooms OWNER TO postgres;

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
    updated_at timestamp(3) without time zone NOT NULL,
    title text,
    for_whom text,
    furnished_status text,
    amenities text[],
    security_deposit numeric,
    available_from timestamp(3) without time zone,
    rules text,
    nearby_landmark text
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
    qr_code_image text,
    first_booking_offer_claimed boolean DEFAULT false NOT NULL,
    wallet_balance double precision DEFAULT 0 NOT NULL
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
0f16f4cc-4106-41c8-bb12-ab4341ec1f66	0b893d378ef7c6773ce54bd7da02b33576f3061656c364038e09a10829b6468b	2026-06-14 12:42:45.411072+00	20260430102531_add_liked_rooms	\N	\N	2026-06-14 12:42:45.390491+00	1
5be0f7d0-07bf-4abc-ada3-bb7da16e9a8f	6567777a1e33e3f3eb9a68592b6ad42364f51b5f366f88a08ed14d02ff4ad5fc	2026-06-14 12:42:45.416491+00	20260525122226_sync_schema	\N	\N	2026-06-14 12:42:45.412068+00	1
f6e4783e-4f16-4594-8058-9289abcce2e1	4b48fa52ffc958233d1867791b10bd3f307d8fe8d2b05e12f0c341038f6b5838	2026-06-14 12:42:45.420823+00	20260525_add_wallet_balance	\N	\N	2026-06-14 12:42:45.417358+00	1
053b2bf0-3068-4d4d-b354-bb323864c3d0	c01fff4847fcc67ea1a3f030742441d66be63112dc3f3fba6aff83197f848124	2026-06-14 12:42:45.425267+00	20260609073138_add_room_fields	\N	\N	2026-06-14 12:42:45.421721+00	1
83157912-324e-4264-8c0b-b624e59b41b3	bcfa98ba36e0f39c3b5ab96af2a4c976560ef6b024881cd3826f333de74348e3	2026-06-14 12:42:45.429975+00	20260609_add_room_fields	\N	\N	2026-06-14 12:42:45.426259+00	1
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
-- Data for Name: liked_rooms; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.liked_rooms (id, user_id, room_id, created_at, updated_at) FROM stdin;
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
9b72bf19-2760-4a66-a629-5d3297d217ea	384e4e84-f5cf-4b55-8dc5-e2c53731af53		0	null	f	2026-06-18 06:23:39.706	2026-06-18 06:27:22.043	{}	talaspur kalan aligarh
ee8ee43b-2e44-4f2d-bc9e-b68c44e207f7	3956346f-43f8-4c03-8a20-14a459662432		0	null	f	2026-06-18 06:28:28.61	2026-06-18 06:28:28.61	{}	xyz
bb8d1acd-ef2a-4bb1-8c58-6f6894af1b2c	4947f4d7-bb1c-405e-8673-294d844a17b3		0	null	f	2026-06-18 06:32:09.79	2026-06-18 06:37:07.256	{"AC Services"}	xyz
096b16e9-bb20-4ec3-84b3-e8a1dce9fbe9	81a7d3f8-3ff6-4738-9d03-ee5fdfe9bee2		0	null	f	2026-06-18 06:41:20.569	2026-06-18 06:41:20.569	{}	yyy
ecc36c1d-56ae-409f-85ff-1513ef197b21	032ad5e6-868f-468a-9d31-bf9a9e2de410		0	null	f	2026-06-18 06:42:19.922	2026-06-18 06:42:19.922	{}	yyy
cd02a149-8800-4964-9fd1-1e321177c6d5	1a39a8d5-f852-465d-bab0-643c8c97178b		0	null	f	2026-06-18 06:43:14.535	2026-06-18 06:43:14.535	{}	yyy
b443af72-68e5-448d-9088-bd0851d15042	fd84a760-5215-4e6b-823b-9278922b8e05		0	null	f	2026-06-18 06:43:58.385	2026-06-18 06:43:58.385	{}	yyy
d131757d-b1ec-46cb-b9bf-dff7c5aa214c	8d562de4-34fc-4f21-b837-f68dcb36c8e0		0	null	f	2026-06-18 06:47:16.706	2026-06-18 06:52:23.993	{}	nagla manshi
76caaf4c-156c-439e-8b67-5d0dbf1098ba	70cc9a31-647e-48d1-b380-d75a90dbc45f		0	null	f	2026-06-18 06:45:06.366	2026-06-18 08:16:39.149	{}	Quarshi
ddca2c79-50d0-43eb-b35a-91e9e89f305e	1097f2c2-f6ca-4ca6-afb4-ec781b3be202		0	null	f	2026-06-18 08:20:43.408	2026-06-18 08:20:43.408	{}	yyy
b5bb1fb9-1e71-4bb5-ae73-01c2d43ac8ec	b06e4dd3-52de-400a-a768-6eead3b74564		0	null	f	2026-06-18 06:49:25.952	2026-06-18 07:08:42.829	{Plumber}	maulana azad nagar gali no 4 jamalpur ,,sasni gate
256b6f5c-77dd-4c3c-bde6-a6a1bf112c35	37179fd9-36e4-4746-a47d-816b27fc4e78		0	null	f	2026-06-18 06:52:44.625	2026-06-18 07:09:53.471	{}	Quarshi
53c6647e-c723-459f-bb48-fb8374fbcf48	2e7d8157-c5ff-4cb4-8cd0-92ee2fd8b630		0	null	f	2026-06-18 06:53:42.744	2026-06-18 07:21:57.444	{}	dhaurra , Quarsi    
bd688c76-0e9c-4602-91a2-9648a417b3d6	088e984c-3b52-456a-a930-eae96bce74f5		0	null	f	2026-06-18 07:23:38.43	2026-06-18 07:24:46.512	{}	marriage road, atah chungi , Quarshi
d55140bc-9bac-43a9-9813-b7b589c4b0c5	bf133034-3b8e-4a1b-8330-08900a84f630		0	null	f	2026-06-18 06:35:14.227	2026-06-18 07:32:45.343	{}	pac ramghat road 
5f9c91fc-3e92-4fbc-b4d8-e23270267124	6a60e4d4-c612-4f7b-a34b-50eb643999f1		0	null	f	2026-06-18 06:39:12.765	2026-06-18 07:48:05.109	{}	Talanagri ,harduaganj quarshi
0b8b70c9-9c8a-4158-b4db-f563420deda6	2db3d368-c88d-49b7-b406-32e823e60693		0	null	f	2026-06-18 06:45:42.36	2026-06-18 08:27:15.225	{}	etah chungi
b0289e60-1592-460d-9b27-2acb78b89be8	faf7dadd-6229-461b-a913-28fc52fc24c9		0	null	f	2026-06-18 08:47:06.758	2026-06-18 08:47:06.758	{}	yyy
9eaaa9ab-8dbf-4d22-8ce8-b86c3a49947e	c0f40798-ab57-4c64-b30c-c9bc2a59078d		0	null	f	2026-06-18 08:07:20.544	2026-06-18 08:07:20.544	{}	yyy
a8c050f6-8759-40cc-b032-9d44c91da4b9	6492ef95-b8f2-4250-b8d0-8113f570cc54		0	null	f	2026-06-18 08:08:29.311	2026-06-18 08:08:29.311	{}	yyy
d5793cd2-1a09-464d-a810-9be88873cdff	50dc4f1e-049b-4500-89fe-324b5cdfc193		0	null	f	2026-06-18 08:10:09.891	2026-06-18 08:10:09.891	{}	yyy
aa85fc8c-7f27-4ce8-b40f-f3ed0ed029fe	09020035-0970-4b82-9d4f-fb5e5825c615		0	null	f	2026-06-18 08:10:54.604	2026-06-18 08:10:54.604	{}	yyy
d198b165-30ba-4bc6-bb30-dea8663b72df	75d1b197-9538-46f1-99ce-622d4771ad1a		0	null	f	2026-06-18 08:11:57.37	2026-06-18 08:11:57.37	{}	yyy
9823f79f-00dc-41cd-a3b3-1835a927c501	d21d84f2-27cd-4f6a-a492-1eb9ffb51ffd		0	null	f	2026-06-18 08:13:42.287	2026-06-18 08:13:42.287	{}	yyy
c7c6a644-5af9-4308-8d70-fa2ade3c4c30	d0e4d421-0244-48b6-bc0a-e119d2f202a7		0	null	f	2026-06-18 08:28:51.302	2026-06-18 08:28:51.302	{}	yyy
f34ad609-67f3-4702-8dec-ab5d6ae5d636	c8394765-ea91-4701-a460-e16a6c4d89c5		0	null	f	2026-06-18 08:30:09.716	2026-06-18 08:30:09.716	{}	yyy
d9737e98-f1f5-4b78-95b1-63caba797b02	c9159e78-738b-4c20-9e58-9d7a7e278458		0	null	f	2026-06-18 08:17:38.685	2026-06-18 08:30:54.663	{}	Quarshi
581d2dae-9008-4df4-a9f9-7fd5dbbce561	ec32a3a4-c879-4657-aece-1c603350fba6		0	null	f	2026-06-18 08:32:45.913	2026-06-18 08:32:45.913	{}	yyy
cc0c8961-4545-4ac0-a825-40bc96001a99	c2a5edf3-be86-435b-98fe-8cc6112d34a7		0	null	f	2026-06-18 08:15:05.963	2026-06-18 08:40:41.339	{Plumber}	etah chungi
3dccd37d-35e0-41a6-8070-73b55db14912	96530a1d-0992-46e5-9afe-4c0e46939d23		0	null	f	2026-06-18 06:40:34.453	2026-06-18 08:41:58.248	{Plumber}	Talaspur kalan aligarh
4775c3d4-9955-4792-a58b-4e975c3e94bb	862f25b1-1172-48c3-8161-4dde56aa8764		0	null	f	2026-06-18 09:00:54.049	2026-06-18 09:00:54.049	{}	yyyy
b4bfe977-02ad-441b-ad27-0c9095e7fe1d	c25a6b51-74d4-4c7a-be73-9a86ca26da2a		0	null	f	2026-06-18 08:34:02.209	2026-06-18 08:44:26.626	{Painter}	yyy
73ac1aec-6a42-4e7b-8db4-23885da3989b	d704e0c0-b16a-48e5-b352-ef7d068d3141		0	null	f	2026-06-18 08:46:13.241	2026-06-18 08:46:13.241	{}	yyy
f24ad7dc-c328-4167-bb5b-ace77db67719	bfb311c7-1d38-453a-afa2-f35888b5a69c		0	null	f	2026-06-18 08:35:08.558	2026-06-18 08:50:01.895	{Painter}	tender work all 
e7818978-6ab8-4363-8a62-bdb98167aa59	79bce25a-4650-4582-afe9-c1a3300ab1aa		0	null	f	2026-06-18 08:52:48.226	2026-06-18 08:52:48.226	{}	yyy
727c2979-714d-4e14-9db1-6b3442714db5	87b2d4c1-919f-4b4c-84a9-c25a99d7654d		0	null	f	2026-06-18 08:57:12.538	2026-06-18 08:57:12.538	{}	yyy
974b6ddb-d1ae-413d-8627-fd45eb4682a8	e3ff8566-effc-4ec7-a6a5-7cd0f40e4456		0	null	f	2026-06-18 08:15:51.92	2026-06-18 08:57:35.331	{Plumber}	Plumber, tender
2ee620d1-93e2-4136-88aa-6e6e3ecf36b6	8e3cf874-b12f-4f61-a5c8-14862a9bba74		0	null	f	2026-06-18 08:58:52.065	2026-06-18 09:04:20.76	{Plumber}	Jayganj, Sasni gate
85479731-34e2-4739-b378-219c8cb3bcf4	4a1d25a6-dacc-4b0c-9ac2-780a5fe285e3		0	null	f	2026-06-18 09:12:13.55	2026-06-18 09:16:31.057	{Electrician}	yyy
d9008ac0-f4e9-4b6c-968b-e0e04b208cab	1a6bcb61-068e-4c3c-8a1c-b6d223a2614a		0	null	f	2026-06-18 09:06:44.557	2026-06-18 09:10:09.227	{Plumber}	yyy
8ea2b6fc-a959-4530-84c8-5098c315b5b3	c576d751-fb95-4b41-af8f-3996b4599a7f		0	null	f	2026-06-18 09:01:45.274	2026-06-18 09:10:38.466	{Plumber}	Sasni gate
9bc424d8-6495-496d-be9f-363597280e4d	5a80a001-0665-459f-9054-73082cee9da8		0	null	f	2026-06-18 09:09:04.759	2026-06-18 09:13:59.873	{Plumber}	Jamalpur ,phatak
b819123a-af21-4800-8899-e57e8eefa723	68636380-dfa5-4e0b-acb6-75c9b2b82104		0	null	f	2026-06-18 09:14:31.891	2026-06-18 09:16:19.527	{Electrician}	yyy
4c60dd0f-a2d3-4ea8-a71b-0f1f485b00de	25b5c828-ce83-479a-ba9c-78c76618189a		0	null	f	2026-06-18 09:07:57.54	2026-06-18 09:18:32.805	{Plumber}	 sahensabad Jamalpur , prathbha colony, delhi gate,
9d904880-5480-4604-9dc7-97cb20c0eb6e	ed32d50f-e0ce-4802-acf9-482e702c8407		0	null	f	2026-06-18 09:19:47.522	2026-06-18 09:25:12.402	{Electrician}	yyy
09eba1ff-d278-43fd-b184-daf4a9ba5b83	070332e9-07d6-4776-8184-c16854c15f44		0	null	f	2026-06-18 09:26:20.756	2026-06-18 09:27:16.43	{Electrician}	yyy
25d574e8-0eb0-44a1-bfbc-44e441088bcb	7872a9b8-4c22-47d0-bd16-a1acc49a80fb		0	null	f	2026-06-18 09:20:52.41	2026-06-18 09:32:35.12	{Electrician}	kasimpur  jamalpur,harduaganj
305f5a52-fc46-4095-ad86-015b9b4707d3	51229c8e-e88c-4a9d-8de5-e5388a357a9f		0	null	f	2026-06-18 10:10:16.947	2026-06-18 10:10:16.947	{}	Quarshi
b04a95dd-6285-403f-99d0-405b8e14a13a	3da5f471-9717-4728-a77e-23fe0a885167		0	null	f	2026-06-18 09:31:14.791	2026-06-18 09:37:28.399	{Plumber}	yyy
3a907fc7-7897-4b7b-9c62-457a8ec9ed25	d1921594-d6e4-4891-bcb4-2f1d7fd90dec		0	null	f	2026-06-18 09:30:06.803	2026-06-18 09:37:40.585	{Plumber}	yyy
7b824dc3-c8f5-4954-b535-78e92ae2d68f	4aa6b7d3-2cca-41ea-8e53-5a96352b15e6		0	null	f	2026-06-18 09:28:12.189	2026-06-18 09:38:22.224	{Plumber}	yyy
0addaa05-1a1a-4977-a3ee-1b3259d6a357	de70d077-93be-4b78-963f-0d309502d66e		0	null	f	2026-06-18 09:35:58.357	2026-06-18 09:45:28.071	{Plumber}	Jalalpur 
96ea152d-27fb-453c-adb1-8d0185b26096	86473243-ee61-4f0d-a5bd-63ce34e727be		0	null	f	2026-06-18 09:47:49.355	2026-06-18 09:49:25.638	{Plumber}	yyy
cb4e2552-53b7-4ef5-993f-418256d55d3d	e96fec89-cc3b-451f-9af1-d8fdb7dde7c2		0	null	f	2026-06-18 09:45:59.307	2026-06-18 09:49:42.518	{Plumber}	yyy
83281dfa-1999-4197-b69a-9c1deb827e68	4a2d8490-0d61-4d34-802f-f56e94a4056d		0	null	f	2026-06-18 09:44:50.717	2026-06-18 09:50:04.959	{Plumber}	yyy
5d018f09-3ca6-44bc-af5c-efa5e2f6a41a	d23c26c7-199d-416e-a750-5fedcc40bd52		0	null	f	2026-06-18 09:48:42.57	2026-06-18 09:52:01.814	{Plumber}	mahrabal station
0833c47f-df10-4e9e-a2b1-27a9081e6363	25c7cc44-49f1-4eb0-9e61-0e5f1a7b3086		0	null	f	2026-06-18 09:54:22.153	2026-06-18 09:58:36.458	{Painter}	yyy
1000df20-98e4-4799-bb69-be55f8f81f02	e0be3977-252f-4712-8b85-6fe909c175d6		0	null	f	2026-06-18 09:53:15.261	2026-06-18 10:12:25.789	{Painter}	etah chungi
068bef01-b924-4cc3-998f-c1404a93178a	80355e39-06fb-471d-bb9f-0bc5556f1e51		0	null	f	2026-06-18 09:55:13.567	2026-06-18 09:59:45.266	{Painter}	soot mill ,chaurah
14bbfb42-a3e2-482e-937e-3f8b1df7eb02	70ac0f2e-46d8-45a9-aaa3-a6825c082237		0	null	f	2026-06-18 09:58:05.989	2026-06-18 10:00:44.604	{Painter}	yyyy
0ac2ec34-f4e9-420a-8788-cc64a3c5754e	c9aa70ff-bc09-48fb-a94b-1bdc2da14c2d		0	null	f	2026-06-18 10:08:14.682	2026-06-18 10:12:39.378	{Electrician}	R.A.F ,Quarshi
8f262be7-1f38-49e3-9c0a-aa6a0b276504	24a2ea5d-2f86-4216-b834-b29c6385b68a		0	null	f	2026-06-18 10:13:06.583	2026-06-18 10:13:06.583	{}	yyy
8beb974f-0bff-4034-a040-d406cdee3e4d	ffd734c7-61e5-426f-bfa1-9d21c8984154		0	null	f	2026-06-18 10:16:09.033	2026-06-18 10:19:08.828	{Electrician}	Sarsol
05023fa0-c6a7-4983-bdeb-93e95e67a613	c6980e0f-02b5-43b4-83d4-e6473cdffce2		0	null	f	2026-06-18 10:14:39.146	2026-06-18 10:21:21.295	{Electrician}	Raja nagar colony ,Quarshi
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (id, booking_id, rating, comment, given_by_user_id, received_user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: room_rentals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.room_rentals (id, user_id, month_rent_amount, room_type, location, address, city, state, postal_code, rooms_images, extra_info, created_at, updated_at, title, for_whom, furnished_status, amenities, security_deposit, available_from, rules, nearby_landmark) FROM stdin;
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

COPY public.users (id, name, email, phone_number, password_hash, role, profile_image, is_verified, created_at, updated_at, aadhar_card_img_back, aadhar_card_img_front, qr_code_image, first_booking_offer_claimed, wallet_balance) FROM stdin;
a5946a62-f232-44f9-9324-c206a4a60630	Shyam	sv469370@gmail.com	7078939002	$2b$12$kFmHMZMhJ5.gaIfPT3FB/.2p6HXbpHPNEr.CdlZ9oev7RsYp/NlWm	admin	\N	f	2026-04-20 07:37:04.206	2026-04-20 07:37:04.206	\N	\N	\N	f	0
0319e436-2967-4049-ba00-780ff8eae9ba	arjun	sv46930@gmail.com	9027442940	$2b$12$ER7rxcTBHv460HeoHHnjYOPFad5HT.KR0H0i87wk6dvOYLQxZzogG	provider	\N	f	2026-04-20 07:43:23.149	2026-04-20 07:43:23.149	\N	\N	\N	f	0
23dd0b59-1709-4378-83d4-5e3f2dd1ee19	7078939001	7078939001@quicksuvidha.local	7078939001	$2b$12$O9U1ikuinUkj30SGfbDRt.dCdYqIG.Xk6sRaLmBqFmV646K8Jg8zS	customer	sd	f	2026-04-20 12:57:10.787	2026-04-20 12:57:10.787	\N	\N	\N	f	0
cab3aaf5-07b3-4ad2-bc85-bff642ae039b	+919027442948	+919027442948@quicksuvidha.local	+919027442948	$2b$12$AGyFA7BoCGNGfQ5n3F.y8OkqRQ/4uzJ4iLhuk2f2HPQ/EJ7.MbPM.	customer	sd	f	2026-06-17 11:28:23.808	2026-06-17 11:28:23.808	\N	\N	\N	f	0
384e4e84-f5cf-4b55-8dc5-e2c53731af53	deepkak kumar	9727861805@email.com	9727861805	$2b$12$veCp8HVqr4XpfZ4XrE2G9eWkm9pWbQEiY91o8G3ydbbobjBgVrhbK	provider	\N	f	2026-06-18 06:23:39.693	2026-06-18 06:27:22.04	\N	\N	\N	f	0
3956346f-43f8-4c03-8a20-14a459662432	Harpal singh	7351145494@email.com	7351145494	$2b$12$hXv03FOrTsaEYJpQtXlHVOFURR/biYRXNLYhYa88BJNZj.7u5MMFS	provider	\N	f	2026-06-18 06:28:28.604	2026-06-18 06:28:28.604	\N	\N	\N	f	0
bf133034-3b8e-4a1b-8330-08900a84f630	Balveer singh	9761421185@email.com	9761421185	$2b$12$O7GiprbEzXXwYHapWmW1/O.mwOaai2PhamvBqR8cFWpzG8ht6cPUG	provider	\N	f	2026-06-18 06:35:14.221	2026-06-18 07:32:45.341	\N	\N	\N	f	0
4947f4d7-bb1c-405e-8673-294d844a17b3	kapil kumar	8191089969@email.com	8191089969	$2b$12$30v3w8Ot2scuWqpPV7zkv.sl5sZ44OJFg1JNLG2hJH2Wzn2Pe0Vj2	provider	\N	f	2026-06-18 06:32:09.785	2026-06-18 06:37:07.253	\N	\N	\N	f	0
81a7d3f8-3ff6-4738-9d03-ee5fdfe9bee2	neeraj Singh	91173115536@email.com	91173115536	$2b$12$7iD6axc10ESyFNuMDFJFo.tI.MKmCYhdz/MjzOU18OQTha4E4YQLO	provider	\N	f	2026-06-18 06:41:20.563	2026-06-18 06:41:20.563	\N	\N	\N	f	0
032ad5e6-868f-468a-9d31-bf9a9e2de410	ajay Singh	6396195636@email.com	6396195636	$2b$12$xAGf3w315bt3d/4MIhMyUOG5.n6tysDkc/hmA8WUY3r1t.rLmUfF2	provider	\N	f	2026-06-18 06:42:19.917	2026-06-18 06:42:19.917	\N	\N	\N	f	0
1a39a8d5-f852-465d-bab0-643c8c97178b	beerpal singh	9627093011@email.com	9627093011	$2b$12$Sl7GOusGXPTW5xzVa8.LuObc2a5AhRyD8eoo5YKwW3D9GEXsKd/S6	provider	\N	f	2026-06-18 06:43:14.528	2026-06-18 06:43:14.528	\N	\N	\N	f	0
fd84a760-5215-4e6b-823b-9278922b8e05	Tinnu singh	9761705356@email.com	9761705356	$2b$12$Xhv2gLJiNTbB5v5bby6e0OSnTEhj3WZQ80LolPWLgNofpp7/IF6rm	provider	\N	f	2026-06-18 06:43:58.364	2026-06-18 06:43:58.364	\N	\N	\N	f	0
6a60e4d4-c612-4f7b-a34b-50eb643999f1	devendra singh	9536214228@email.com	9536214228	$2b$12$oztNR1MpDxvX/PpE0eQOXebr6aQm/hrMcRo7zD6plCj1vQCbtrTRS	provider	\N	f	2026-06-18 06:39:12.759	2026-06-18 07:48:05.106	\N	\N	\N	f	0
8d562de4-34fc-4f21-b837-f68dcb36c8e0	Dinesh	9719903315@email.com	9719903315	$2b$12$yd0q8Nj0CwjmtYjPyVaHVu85UD9qBJQptJvAF8x3K/Fto.nYXZjWK	provider	\N	f	2026-06-18 06:47:16.696	2026-06-18 06:52:23.991	\N	\N	\N	f	0
70cc9a31-647e-48d1-b380-d75a90dbc45f	santosh singh	8273701170@email.com	8273701170	$2b$12$n2oYN/MpJx0H7dW0rGVyueOfUWEDZM0B8KWUiGHDEFM2A6rx3KOvq	provider	\N	f	2026-06-18 06:45:06.359	2026-06-18 08:16:39.147	\N	\N	\N	f	0
c0f40798-ab57-4c64-b30c-c9bc2a59078d	prempal singh	8533943134@email.com	8533943134	$2b$12$DL2RI/y9gfFrr2ztqhj7rucUiMkWW0jmcsNKgyPZua0x7Ng9Rhpaa	provider	\N	f	2026-06-18 08:07:20.51	2026-06-18 08:07:20.51	\N	\N	\N	f	0
b06e4dd3-52de-400a-a768-6eead3b74564	salman	7037098791@email.com	7037098791	$2b$12$tkaHvvotvjH.VaXOmp7S9eD6LJYgnZ5gtRwwWZ93LlVHyzUcj7s0C	provider	\N	f	2026-06-18 06:49:25.942	2026-06-18 07:08:42.827	\N	\N	\N	f	0
37179fd9-36e4-4746-a47d-816b27fc4e78	bhagwan singh	8171243311@email.com	8171243311	$2b$12$uyCm0vhCVNyKEcfc86E8LuJdzpCmAa06WU8TIJmFl5ij3pzrvgw32	provider	\N	f	2026-06-18 06:52:44.619	2026-06-18 07:09:53.469	\N	\N	\N	f	0
2e7d8157-c5ff-4cb4-8cd0-92ee2fd8b630	javed malik	8077442597@email.com	8077442597	$2b$12$wa2hXxC2mUav9oMqe3vsoOOFNS8CGUYQ61XnxHY6EpWon7V7IjKY.	provider	\N	f	2026-06-18 06:53:42.736	2026-06-18 07:21:57.44	\N	\N	\N	f	0
088e984c-3b52-456a-a930-eae96bce74f5	mukesh Singh	9837372489@email.com	9837372489	$2b$12$xUNUGhYnIfWBOthmJm8oyu1/DS1OIbnwEo5l2LJGD1B3oWpMIjvA2	provider	\N	f	2026-06-18 07:23:38.421	2026-06-18 07:24:46.51	\N	\N	\N	f	0
6492ef95-b8f2-4250-b8d0-8113f570cc54	Pushpendra Singh	8859074015@email.com	8859074015	$2b$12$Uz0gXNN9.t5qRBS1RfXLXOza88F.zYGn7yJV1IsoCm6td7z4SucA2	provider	\N	f	2026-06-18 08:08:29.302	2026-06-18 08:08:29.302	\N	\N	\N	f	0
50dc4f1e-049b-4500-89fe-324b5cdfc193	Rahul Kumar	9368531706@email.com	9368531706	$2b$12$FlHiveVHX/JKhaOmFSqvF.lFa3pFlPvOvZuTVFc3vSRpfyQyI8mRO	provider	\N	f	2026-06-18 08:10:09.862	2026-06-18 08:10:09.862	\N	\N	\N	f	0
09020035-0970-4b82-9d4f-fb5e5825c615	satveer Singh	9058621809@email.com	9058621809	$2b$12$pb.ElFVpncH1AAPhDEgWMu41DbjAQYVkDJxiX4x7wzc.MsssJQgve	provider	\N	f	2026-06-18 08:10:54.595	2026-06-18 08:10:54.595	\N	\N	\N	f	0
75d1b197-9538-46f1-99ce-622d4771ad1a	krishnakant singh	9536344997@email.com	9536344997	$2b$12$XqETWa2/hbmr9Fu11AzQD.d9vVmA78PI6P7JVl7e.HdVCvCrRsZKi	provider	\N	f	2026-06-18 08:11:57.363	2026-06-18 08:11:57.363	\N	\N	\N	f	0
d21d84f2-27cd-4f6a-a492-1eb9ffb51ffd	Vishnu	8909346464@email.com	8909346464	$2b$12$rJ5JoZXhyqWWnmDd9j2vieeCkh/0U2yrQJI3NOyBZ.aPt/yi7.RjS	provider	\N	f	2026-06-18 08:13:42.278	2026-06-18 08:13:42.278	\N	\N	\N	f	0
1097f2c2-f6ca-4ca6-afb4-ec781b3be202	Manoj Kumar	7017528458@email.com	7017528458	$2b$12$088oBM43tqwJKMpFqrwRH.kkiY2fDCnfvPWzbiV0EzJLfyrnDm3pi	provider	\N	f	2026-06-18 08:20:43.383	2026-06-18 08:20:43.383	\N	\N	\N	f	0
2db3d368-c88d-49b7-b406-32e823e60693	ashu singh	6396557480@email.com	6396557480	$2b$12$Tam6akew383/O3QlopDqROVFoqxfEsdfrIRpdrj1sM0u5Ut9GTUbq	provider	\N	f	2026-06-18 06:45:42.355	2026-06-18 08:27:15.221	\N	\N	\N	f	0
d0e4d421-0244-48b6-bc0a-e119d2f202a7	Laxmi	8859312812@email.com	8859312812	$2b$12$G2s068/F.6PkaJmQZIDf/ebaVXAihUxclxZeqXx7JeIVwPlP2HKoC	provider	\N	f	2026-06-18 08:28:51.294	2026-06-18 08:28:51.294	\N	\N	\N	f	0
c8394765-ea91-4701-a460-e16a6c4d89c5	Alwaaz	9149080531@email.com	9149080531	$2b$12$wKYUtGgcTl81TSpO1AdrfuaWWSUFb1hmo7P//RfaPkJzw.kn0vjMe	provider	\N	f	2026-06-18 08:30:09.709	2026-06-18 08:30:09.709	\N	\N	\N	f	0
c9159e78-738b-4c20-9e58-9d7a7e278458	Pawan Kumar	9927142648@email.com	9927142648	$2b$12$CuScjVGUt47yS0kbEfV0.uitp9X/M3sJWuYMfHpWRD3scjRSGQ4fm	provider	\N	f	2026-06-18 08:17:38.679	2026-06-18 08:30:54.661	\N	\N	\N	f	0
ec32a3a4-c879-4657-aece-1c603350fba6	Dilsaaz	84102817786@email.com	84102817786	$2b$12$245UuxBLjL21ky4SYhEjOOQy1VHLphgkQe/Et5o/Vkto4mCZmGpQ6	provider	\N	f	2026-06-18 08:32:45.906	2026-06-18 08:32:45.906	\N	\N	\N	f	0
96530a1d-0992-46e5-9afe-4c0e46939d23	Ramveer singh	9639836433@email.com	9639836433	$2b$12$cAzu0mL.E6BbsZgw2kbz4ucSSIlV.3mZzzblNuNwHsCPRRlnoPULq	provider	\N	f	2026-06-18 06:40:34.442	2026-06-18 08:41:58.247	\N	\N	\N	f	0
c25a6b51-74d4-4c7a-be73-9a86ca26da2a	Faheem Khan	9319879373@email.com	9319879373	$2b$12$zIZhcPJR3tpp8l4B.GJzHuZDY4.Gb075xRK6ASOCihFeGZCyK1bQK	provider	\N	f	2026-06-18 08:34:02.201	2026-06-18 08:44:26.625	\N	\N	\N	f	0
bfb311c7-1d38-453a-afa2-f35888b5a69c	Sharukh khan	7906522507@email.com	7906522507	$2b$12$9N/NcVqWqwt0r26r81DXXu0xqTxEIbB0uVYifJFAgzTqvZ7Uc4VPy	provider	\N	f	2026-06-18 08:35:08.549	2026-06-18 08:50:01.89	\N	\N	\N	f	0
e3ff8566-effc-4ec7-a6a5-7cd0f40e4456	Nitesh Singh	7983726580@email.com	7983726580	$2b$12$HODfw/NZZlA36hSdRYgQv.NsOd2T.U0AWq8voiW4eAMU4eKQR3xQ.	provider	\N	f	2026-06-18 08:15:51.913	2026-06-18 08:57:35.328	\N	\N	\N	f	0
c2a5edf3-be86-435b-98fe-8cc6112d34a7	chotu Singh	9193731404@email.com	9193731404	$2b$12$QW92iWQTZ0OpuFcxrO4a..ydxVitQI.9ns0mIaw58XJcOOslevWty	provider	\N	f	2026-06-18 08:15:05.954	2026-06-18 08:40:41.333	\N	\N	\N	f	0
d704e0c0-b16a-48e5-b352-ef7d068d3141	Kumarpal	9719898276@email.com	9719898276	$2b$12$gIx2RvPKuJo2EC/Gtz3rBex1Ua6oE4r79kBl7OQ2AVc7HIANxZ97e	provider	\N	f	2026-06-18 08:46:13.217	2026-06-18 08:46:13.217	\N	\N	\N	f	0
faf7dadd-6229-461b-a913-28fc52fc24c9	Vishnu Kumar	9759080215@email.com	9759080215	$2b$12$Zmbjo8zMnbNY2JIP4W7PNucCiExcYU8.lIsouC6OPPRDkwD2SPHfq	provider	\N	f	2026-06-18 08:47:06.748	2026-06-18 08:47:06.748	\N	\N	\N	f	0
79bce25a-4650-4582-afe9-c1a3300ab1aa	vaibhav singh	8273818388@email.com	8273818388	$2b$12$q7q8FDxtzxgo6QLvG08T3u0asLqYMeuIM37JujYBn1.nFpXg1TZvm	provider	\N	f	2026-06-18 08:52:48.218	2026-06-18 08:52:48.218	\N	\N	\N	f	0
87b2d4c1-919f-4b4c-84a9-c25a99d7654d	virendra singh	7668651219@email.com	7668651219	$2b$12$QUO3AKuGx3gYdmvKXuDHFOsTodNxoN.Xz8aTzIxiWNC0mOmJxWKdm	provider	\N	f	2026-06-18 08:57:12.531	2026-06-18 08:57:12.531	\N	\N	\N	f	0
862f25b1-1172-48c3-8161-4dde56aa8764	Vijendra Singh	9358890581@email.com	9358890581	$2b$12$SSY3z38jnfh9NP2QCdJhv.Eosrl5NpiUtFX1S0KOSyAzrTRM/z1oK	provider	\N	f	2026-06-18 09:00:54.016	2026-06-18 09:00:54.016	\N	\N	\N	f	0
7872a9b8-4c22-47d0-bd16-a1acc49a80fb	Vinod sharma	9528481022@email.com	9528481022	$2b$12$8nJBGyjon5hrj5Ki2Gmc8uWORNijvwoFxmhzLcPWrG0N.BcxA3qiC	provider	\N	f	2026-06-18 09:20:52.401	2026-06-18 09:32:35.116	\N	\N	\N	f	0
8e3cf874-b12f-4f61-a5c8-14862a9bba74	vikash Singh	9068239307@email.com	9068239307	$2b$12$I/gVkpgUj5nMfyv9nN.49egcChHWkoS29GjhZk34fb76FOeoQGj2C	provider	\N	f	2026-06-18 08:58:52.055	2026-06-18 09:04:20.759	\N	\N	\N	f	0
d23c26c7-199d-416e-a750-5fedcc40bd52	Manoj Kumar	7618640261@email.com	7618640261	$2b$12$orqfC8ys20RVhGWfPsYyE.UpymO7R3YJ64UHUVeDeOQWMY7uzgMLW	provider	\N	f	2026-06-18 09:48:42.562	2026-06-18 09:52:01.809	\N	\N	\N	f	0
1a6bcb61-068e-4c3c-8a1c-b6d223a2614a	Yashin khan	6396069812@email.com	6396069812	$2b$12$CN7vfAWDC5FBnrXQR1hUZu2pgrEamUiRm5KnbIsmjZqW9ojmawkru	provider	\N	f	2026-06-18 09:06:44.544	2026-06-18 09:10:09.221	\N	\N	\N	f	0
c576d751-fb95-4b41-af8f-3996b4599a7f	sanjay singh	9368455620@email.com	9368455620	$2b$12$0kh9RDlc7UqUu5Olemw.AO0Y/c/vJLEKZxE2lGyQE8035GT/DrtD6	provider	\N	f	2026-06-18 09:01:45.268	2026-06-18 09:10:38.465	\N	\N	\N	f	0
3da5f471-9717-4728-a77e-23fe0a885167	Thansingh	7830726307@email.com	7830726307	$2b$12$9o8Hj1fmVkAIJeuoewzebOWYLJPgR2479OIRzFE7qmHq6rc2YkCfG	provider	\N	f	2026-06-18 09:31:14.786	2026-06-18 09:37:28.397	\N	\N	\N	f	0
5a80a001-0665-459f-9054-73082cee9da8	Ben ,[Mona]	7055601244@email.com	7055601244	$2b$12$orI3U5hTbMd3Z7/bzF.nF.wsQiUJkq06YKzXAlAokXB2AXICszGK.	provider	\N	f	2026-06-18 09:09:04.746	2026-06-18 09:13:59.871	\N	\N	\N	f	0
68636380-dfa5-4e0b-acb6-75c9b2b82104	Monu singh	8679389015@email.com	8679389015	$2b$12$k/E7wMndF2ee.Ylrg5/Q0eYfgr7Gftg4r9Q4vZv2ePeXCeauek6Zy	provider	\N	f	2026-06-18 09:14:31.842	2026-06-18 09:16:19.525	\N	\N	\N	f	0
4a1d25a6-dacc-4b0c-9ac2-780a5fe285e3	Ankit Kumar	7668981339@email.com	7668981339	$2b$12$VXeRO2n5.oBvTp966A.Y5.i/vpGrUrj4kb7Wv/gxdkxCEbrJ54Zji	provider	\N	f	2026-06-18 09:12:13.542	2026-06-18 09:16:31.056	\N	\N	\N	f	0
25b5c828-ce83-479a-ba9c-78c76618189a	sharukh khan	7417348270@email.com	7417348270	$2b$12$cdvCgGRrOWPtE0aQ0JRhW.MyUY9KTxkfFnZLyKF0QgC4WmowbV2pm	provider	\N	f	2026-06-18 09:07:57.533	2026-06-18 09:18:32.803	\N	\N	\N	f	0
d1921594-d6e4-4891-bcb4-2f1d7fd90dec	Deepak Kumar	7668509892@email.com	7668509892	$2b$12$S.13iGNZJHxvLe3CKP2ITe6UlwoErBbpFOGIHxhHsRXi/SDOP0/wC	provider	\N	f	2026-06-18 09:30:06.796	2026-06-18 09:37:40.583	\N	\N	\N	f	0
ed32d50f-e0ce-4802-acf9-482e702c8407	Saurabh Kumar	8006241714@email.com	8006241714	$2b$12$ITH8ra1o2vZdi2b85mneReTkepss/AvF2V2kC3RQXlkB3pcqQCc.O	provider	\N	f	2026-06-18 09:19:47.515	2026-06-18 09:25:12.399	\N	\N	\N	f	0
070332e9-07d6-4776-8184-c16854c15f44	Kapil Kumar	9045056208@email.com	9045056208	$2b$12$mNCxBG8DlKJdV4GUp3H2reuQCXLmNo7MzzbyzZnflFwKV08tYCON6	provider	\N	f	2026-06-18 09:26:20.75	2026-06-18 09:27:16.428	\N	\N	\N	f	0
4aa6b7d3-2cca-41ea-8e53-5a96352b15e6	Monu singh	6398998237@email.com	6398998237	$2b$12$Ais9Zc0iAYkMvdN68fIlAOMRepi1.OnmY6q21nqOujlRt2eRxd0ra	provider	\N	f	2026-06-18 09:28:12.18	2026-06-18 09:38:22.223	\N	\N	\N	f	0
de70d077-93be-4b78-963f-0d309502d66e	Rakesh Kumar	9654553062@email.com	9654553062	$2b$12$C/M36OttzcoQfZnV7ZvTUuklSC32nuK.3C6uh5m/u1HnKmwm360Z.	provider	\N	f	2026-06-18 09:35:58.313	2026-06-18 09:45:28.068	\N	\N	\N	f	0
70ac0f2e-46d8-45a9-aaa3-a6825c082237	Ravi Kumar	6396896327@email.com	6396896327	$2b$12$GWFmoaK9j0wQ2bvBJsjbuOH4pUAYM5hw8iJSlqPD7mlfd5zRkP6pG	provider	\N	f	2026-06-18 09:58:05.98	2026-06-18 10:00:44.603	\N	\N	\N	f	0
86473243-ee61-4f0d-a5bd-63ce34e727be	Pavan Singh	8532883790@email.com	8532883790	$2b$12$WPdnT7oDGDeU6Sw3BpJhLOkbm51ZYG6LThjaD/Zh.K67YUZrHsqxK	provider	\N	f	2026-06-18 09:47:49.348	2026-06-18 09:49:25.635	\N	\N	\N	f	0
e96fec89-cc3b-451f-9af1-d8fdb7dde7c2	Shivam	8532841158@email.com	8532841158	$2b$12$6.8qNntj3lHFkh0nqENHn.6f2wzXmhQ2xoPKrDMe6jttQ2I3xzMj2	provider	\N	f	2026-06-18 09:45:59.297	2026-06-18 09:49:42.517	\N	\N	\N	f	0
4a2d8490-0d61-4d34-802f-f56e94a4056d	Rahul Kumar	8222025084@email.com	8222025084	$2b$12$Dy1d2NzmNi32TaPJqqce0O/YoCgqvCbeUXoebq0SmQpLwmTNjEPX2	provider	\N	f	2026-06-18 09:44:50.711	2026-06-18 09:50:04.958	\N	\N	\N	f	0
25c7cc44-49f1-4eb0-9e61-0e5f1a7b3086	Nazim khan	8126595380@email.com	8126595380	$2b$12$NasEsNGQPIz5OVBoQ6mFBuzPJZKndD9Wk2qGum9i4qxILNckyWgAO	provider	\N	f	2026-06-18 09:54:22.146	2026-06-18 09:58:36.457	\N	\N	\N	f	0
e0be3977-252f-4712-8b85-6fe909c175d6	Ashiv	9756613642@email.com	9756613642	$2b$12$4TlwwpX7Wo4WJJelrdJps.zZ12xw9/EbRNrzSJuS0Mr9.5VW4sdpG	provider	\N	f	2026-06-18 09:53:15.254	2026-06-18 10:12:25.787	\N	\N	\N	f	0
80355e39-06fb-471d-bb9f-0bc5556f1e51	Bhura	7534041975@email.com	7534041975	$2b$12$HBvJSorEXFFhclXgbTPKTe3ZotZwX69rDWTXz/mwzX67NfK6Lf3n2	provider	\N	f	2026-06-18 09:55:13.56	2026-06-18 09:59:45.263	\N	\N	\N	f	0
51229c8e-e88c-4a9d-8de5-e5388a357a9f	Sanjay singh	9720591792@email.com	9720591792	$2b$12$IBNYLbv9xi9qPiuqMP4MG.RdbVQeDT4Z8jU0Yev57LoJ8Usyy1tFe	provider	\N	f	2026-06-18 10:10:16.935	2026-06-18 10:10:16.935	\N	\N	\N	f	0
ffd734c7-61e5-426f-bfa1-9d21c8984154	Arendra singh	7078199634@email.com	7078199634	$2b$12$tCCAJayoLHsZaXz4pwl.ZO8kBcrsSMPVXa6yQiV59p9Rms417aiD6	provider	\N	f	2026-06-18 10:16:09.024	2026-06-18 10:19:08.826	\N	\N	\N	f	0
c9aa70ff-bc09-48fb-a94b-1bdc2da14c2d	Yogesh kumar	8077075362@email.com	8077075362	$2b$12$NPRNS70SJ6SwswtdwE7K7u8./wyv8q7ccifUAuzF5OaQfjp8QQPLW	provider	\N	f	2026-06-18 10:08:14.674	2026-06-18 10:12:39.374	\N	\N	\N	f	0
24a2ea5d-2f86-4216-b834-b29c6385b68a	Yogendra Singh	9557087272@email.com	9557087272	$2b$12$0BlgMFpiWVoggTfi.4a5IejPb3ORcI5cl.n9yAs1rYwYBON4QhjA6	provider	\N	f	2026-06-18 10:13:06.574	2026-06-18 10:13:06.574	\N	\N	\N	f	0
c6980e0f-02b5-43b4-83d4-e6473cdffce2	Arbash khan	6395656605@email.com	6395656605	$2b$12$ho2lUTFCdfWtOFDCaBIGkOGk.KPTRxCxLqpw5zcwNKaQWuHYmcdIS	provider	\N	f	2026-06-18 10:14:39.136	2026-06-18 10:21:21.292	\N	\N	\N	f	0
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
-- Name: liked_rooms liked_rooms_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.liked_rooms
    ADD CONSTRAINT liked_rooms_pkey PRIMARY KEY (id);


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
-- Name: liked_rooms_user_id_room_id_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX liked_rooms_user_id_room_id_key ON public.liked_rooms USING btree (user_id, room_id);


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
-- Name: liked_rooms liked_rooms_room_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.liked_rooms
    ADD CONSTRAINT liked_rooms_room_id_fkey FOREIGN KEY (room_id) REFERENCES public.room_rentals(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: liked_rooms liked_rooms_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.liked_rooms
    ADD CONSTRAINT liked_rooms_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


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

\unrestrict c1t6RZUM6E68YzgdiFRKjQ2fOJlLCPZiSDb7luy81bxpS4Lbtfl2UYwditSL9dE

