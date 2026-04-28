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
-- Name: data; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.data (
    name character varying(22),
    games_played integer,
    guess_took integer
);


ALTER TABLE public.data OWNER TO freecodecamp;

--
-- Data for Name: data; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.data VALUES ('user_1777368294609', 1, 763);
INSERT INTO public.data VALUES ('user_1777368294609', 1, 743);
INSERT INTO public.data VALUES ('user_1777368294608', 1, 486);
INSERT INTO public.data VALUES ('user_1777368294608', 1, 650);
INSERT INTO public.data VALUES ('user_1777368294609', 1, 69);
INSERT INTO public.data VALUES ('user_1777368294609', 1, 929);
INSERT INTO public.data VALUES ('user_1777368294609', 1, 658);
INSERT INTO public.data VALUES ('user_1777368357725', 1, 183);
INSERT INTO public.data VALUES ('user_1777368357725', 1, 117);
INSERT INTO public.data VALUES ('user_1777368357724', 1, 779);
INSERT INTO public.data VALUES ('user_1777368357724', 1, 604);
INSERT INTO public.data VALUES ('user_1777368357725', 1, 274);
INSERT INTO public.data VALUES ('user_1777368357725', 1, 518);
INSERT INTO public.data VALUES ('user_1777368357725', 1, 840);
INSERT INTO public.data VALUES ('user_1777368454540', 1, 454);
INSERT INTO public.data VALUES ('user_1777368454540', 1, 302);
INSERT INTO public.data VALUES ('user_1777368454539', 1, 110);
INSERT INTO public.data VALUES ('user_1777368454539', 1, 32);
INSERT INTO public.data VALUES ('user_1777368454540', 1, 755);
INSERT INTO public.data VALUES ('user_1777368454540', 1, 154);
INSERT INTO public.data VALUES ('user_1777368454540', 1, 4);
INSERT INTO public.data VALUES ('user_1777368474224', 1, 763);
INSERT INTO public.data VALUES ('user_1777368474224', 1, 72);
INSERT INTO public.data VALUES ('user_1777368474223', 1, 157);
INSERT INTO public.data VALUES ('user_1777368474223', 1, 369);
INSERT INTO public.data VALUES ('user_1777368474224', 1, 747);
INSERT INTO public.data VALUES ('user_1777368474224', 1, 92);
INSERT INTO public.data VALUES ('user_1777368474224', 1, 478);
INSERT INTO public.data VALUES ('user_1777368496787', 1, 726);
INSERT INTO public.data VALUES ('user_1777368496787', 1, 911);
INSERT INTO public.data VALUES ('user_1777368496786', 1, 776);
INSERT INTO public.data VALUES ('user_1777368496786', 1, 128);
INSERT INTO public.data VALUES ('user_1777368496787', 1, 944);
INSERT INTO public.data VALUES ('user_1777368496787', 1, 899);
INSERT INTO public.data VALUES ('user_1777368496787', 1, 272);


--
-- PostgreSQL database dump complete
--

