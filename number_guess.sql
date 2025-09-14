--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer,
    best_game integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_user_id_seq OWNER TO freecodecamp;

--
-- Name: games_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_user_id_seq OWNED BY public.games.user_id;


--
-- Name: test_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.test_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.test_user_id_seq OWNER TO freecodecamp;

--
-- Name: test; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.test (
    user_id integer DEFAULT nextval('public.test_user_id_seq'::regclass),
    username character varying(22),
    games_played integer DEFAULT 0,
    best_game integer DEFAULT 0
);


ALTER TABLE public.test OWNER TO freecodecamp;

--
-- Name: games user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN user_id SET DEFAULT nextval('public.games_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (2, 'user_1757884482164', 2, 534);
INSERT INTO public.games VALUES (21, 'user_1757885619127', 2, 155);
INSERT INTO public.games VALUES (1, 'user_1757884482165', 6, 37);
INSERT INTO public.games VALUES (39, 'user_1757886164343', 2, 186);
INSERT INTO public.games VALUES (4, 'user_1757884996762', 2, 219);
INSERT INTO public.games VALUES (20, 'user_1757885619128', 6, 183);
INSERT INTO public.games VALUES (3, 'user_1757884996763', 6, 6);
INSERT INTO public.games VALUES (6, 'user_1757885098409', 2, 168);
INSERT INTO public.games VALUES (23, 'user_1757885694035', 2, 227);
INSERT INTO public.games VALUES (38, 'user_1757886164344', 6, 320);
INSERT INTO public.games VALUES (5, 'user_1757885098410', 6, 11);
INSERT INTO public.games VALUES (7, 'kevin', 1, 8);
INSERT INTO public.games VALUES (8, 'eduardo', 1, 10);
INSERT INTO public.games VALUES (22, 'user_1757885694036', 6, 537);
INSERT INTO public.games VALUES (10, 'user_1757885273740', 2, 584);
INSERT INTO public.games VALUES (9, 'user_1757885273741', 6, 66);
INSERT INTO public.games VALUES (25, 'user_1757885726611', 2, 756);
INSERT INTO public.games VALUES (41, 'user_1757886175813', 2, 19);
INSERT INTO public.games VALUES (12, 'user_1757885362347', 2, 418);
INSERT INTO public.games VALUES (24, 'user_1757885726612', 6, 79);
INSERT INTO public.games VALUES (11, 'user_1757885362348', 6, 47);
INSERT INTO public.games VALUES (13, 'pepe', NULL, NULL);
INSERT INTO public.games VALUES (40, 'user_1757886175814', 6, 19);
INSERT INTO public.games VALUES (15, 'user_1757885494582', 2, 345);
INSERT INTO public.games VALUES (27, 'user_1757885798276', 2, 548);
INSERT INTO public.games VALUES (14, 'user_1757885494583', 6, 37);
INSERT INTO public.games VALUES (17, 'user_1757885546923', 2, 117);
INSERT INTO public.games VALUES (26, 'user_1757885798277', 6, 302);
INSERT INTO public.games VALUES (16, 'user_1757885546924', 6, 15);
INSERT INTO public.games VALUES (43, 'user_1757886204073', 2, 571);
INSERT INTO public.games VALUES (19, 'user_1757885580087', 2, 203);
INSERT INTO public.games VALUES (29, 'user_1757885810572', 2, 176);
INSERT INTO public.games VALUES (18, 'user_1757885580088', 6, 261);
INSERT INTO public.games VALUES (42, 'user_1757886204074', 6, 84);
INSERT INTO public.games VALUES (28, 'user_1757885810573', 6, 105);
INSERT INTO public.games VALUES (31, 'user_1757885875592', 2, 18);
INSERT INTO public.games VALUES (45, 'user_1757886221175', 2, 239);
INSERT INTO public.games VALUES (30, 'user_1757885875593', 6, 98);
INSERT INTO public.games VALUES (33, 'user_1757886025725', 2, 140);
INSERT INTO public.games VALUES (44, 'user_1757886221176', 6, 13);
INSERT INTO public.games VALUES (32, 'user_1757886025726', 6, 58);
INSERT INTO public.games VALUES (35, 'user_1757886049464', 2, 10);
INSERT INTO public.games VALUES (47, 'user_1757886231824', 2, 487);
INSERT INTO public.games VALUES (34, 'user_1757886049465', 6, 255);
INSERT INTO public.games VALUES (46, 'user_1757886231825', 6, 160);
INSERT INTO public.games VALUES (37, 'user_1757886061990', 2, 466);
INSERT INTO public.games VALUES (36, 'user_1757886061991', 6, 478);
INSERT INTO public.games VALUES (49, 'user_1757886282182', 2, 164);
INSERT INTO public.games VALUES (48, 'user_1757886282183', 6, 26);


--
-- Data for Name: test; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.test VALUES (8, 'test5', 1, 0);
INSERT INTO public.test VALUES (9, 'test6', 9, 3);
INSERT INTO public.test VALUES (5, 'test2', 1, 6);
INSERT INTO public.test VALUES (10, 'test7', 1, 1);
INSERT INTO public.test VALUES (11, 'test10', 1, 4);
INSERT INTO public.test VALUES (2, 'reto', 0, 0);
INSERT INTO public.test VALUES (3, '315', 0, 0);
INSERT INTO public.test VALUES (4, 'test1', 0, 0);
INSERT INTO public.test VALUES (1, 'retro', 0, 0);
INSERT INTO public.test VALUES (6, 'test3', 0, 0);
INSERT INTO public.test VALUES (7, 'test4', 0, 0);


--
-- Name: games_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_user_id_seq', 49, true);


--
-- Name: test_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.test_user_id_seq', 11, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (user_id);


--
-- Name: games games_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

