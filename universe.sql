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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: distand_from_sun; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.distand_from_sun (
    distand_from_sun_id integer NOT NULL,
    distand_in_light_years numeric,
    galaxy_id integer NOT NULL,
    name character varying(20)
);


ALTER TABLE public.distand_from_sun OWNER TO freecodecamp;

--
-- Name: distand_from_sun_distand_from_sun_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.distand_from_sun_distand_from_sun_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.distand_from_sun_distand_from_sun_id_seq OWNER TO freecodecamp;

--
-- Name: distand_from_sun_distand_from_sun_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.distand_from_sun_distand_from_sun_id_seq OWNED BY public.distand_from_sun.distand_from_sun_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    galaxy_type character varying(20),
    diameter_in_thousands_of_years numeric
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    orbit_type character varying(20),
    composition character varying(50),
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    is_habitable boolean,
    have_moons boolean,
    star_id integer NOT NULL,
    number_of_moons integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    age_in_millions_of_years numeric,
    star_type character varying(30),
    number_of_planets integer,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: distand_from_sun distand_from_sun_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.distand_from_sun ALTER COLUMN distand_from_sun_id SET DEFAULT nextval('public.distand_from_sun_distand_from_sun_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: distand_from_sun; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.distand_from_sun VALUES (1, 1300, 4, 'ae aurigae');
INSERT INTO public.distand_from_sun VALUES (2, 40, 5, 'trappist-1');
INSERT INTO public.distand_from_sun VALUES (3, 249, 6, '14 Andromedae');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'No Galaxy', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andrómeda(M31)', 'Una galaxia espiral que es nuestro vecino galáctico más cercano y es visible en el cielo nocturno como una mancha difusa.', 'espiral barrada', 220);
INSERT INTO public.galaxy VALUES (3, 'Vía Láctea', 'La galaxia espiral barrada en la que se encuentra nuestro Sistema Solar, y que se estima que contiene miles de millones de estrellas, incluyendo nuestro Sol.', 'Espiral Barrada', 110);
INSERT INTO public.galaxy VALUES (4, 'Galaxia del Sombrero(M104)', 'Una galaxia espiral también llamada "galaxia en forma de sombrero", que tiene una banda oscura de polvo que atraviesa su disco.', 'Espiral', 50);
INSERT INTO public.galaxy VALUES (5, 'Galaxia del Cigarro(M83)', 'Una galaxia irregular que es famosa por sus explosiones de formación estelar intensa.', 'Irreglar', 37);
INSERT INTO public.galaxy VALUES (6, 'NGC 474', 'galaxia elíptica lenticular ubicada a unos 100 millones de años luz de distancia en la constelación de Piscis. Se caracteriza por sus inusuales estructuras de capas y colas de marea.', 'Elíptica Lenticular', 250);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Directa, Circular', 'Rocas silicatadas y minerales de hierro', 1);
INSERT INTO public.moon VALUES (2, 'Fobos', 'Directa', 'Roca porosa y polvo', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Directa', 'Polvo, roca porosa', 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Directa', 'Roca silicatada, actividad volcanica', 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Directa', 'Hielo, posible océano bajo el agua', 5);
INSERT INTO public.moon VALUES (6, 'Ganimedes', 'Directa', 'Hielo + Roca', 5);
INSERT INTO public.moon VALUES (7, 'Calisto', 'Directa', 'Hielo, roca, posible material orgánico', 5);
INSERT INTO public.moon VALUES (8, 'Titán', 'Directa', 'Hielo, compuestos orgánicos, atmósfera densa', 6);
INSERT INTO public.moon VALUES (9, 'Encélado', 'Directa', 'Hielo, géiseres, núcleo rocoso', 6);
INSERT INTO public.moon VALUES (10, 'Rea', 'Directa', 'Hielo, roca', 6);
INSERT INTO public.moon VALUES (11, 'Dione', 'Directa', 'Hielo, roca', 6);
INSERT INTO public.moon VALUES (12, 'Tetis', 'Directa', 'Hielo', 6);
INSERT INTO public.moon VALUES (13, 'Japeto', 'Directa', 'Hielo, roca, zonas oscuras con compuesto orgánicos', 6);
INSERT INTO public.moon VALUES (14, 'Tritón', 'Retrógrada, elíptica', 'Hielo', 8);
INSERT INTO public.moon VALUES (15, 'Nereida', 'Excéntrica', 'Roca + Hielo', 8);
INSERT INTO public.moon VALUES (16, 'Titania', 'Directa', 'Hielo + Roca', 7);
INSERT INTO public.moon VALUES (17, 'Oberón', 'Directa', 'Hielo + Roca', 7);
INSERT INTO public.moon VALUES (18, 'Umbriel', 'Directa', 'Hielo + Roca', 7);
INSERT INTO public.moon VALUES (19, 'Ariel', 'Directa', 'Hielo + Roca', 7);
INSERT INTO public.moon VALUES (20, 'Wasvar', 'Eliptica', 'Uraxtrina', 9);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'La Tierra', true, true, 2, 1);
INSERT INTO public.planet VALUES (2, 'Mercurio', false, false, 2, 0);
INSERT INTO public.planet VALUES (3, 'Venus', false, false, 2, 0);
INSERT INTO public.planet VALUES (4, 'Marte', false, true, 2, 2);
INSERT INTO public.planet VALUES (5, 'Júpiter', false, true, 2, 95);
INSERT INTO public.planet VALUES (6, 'Saturno', false, true, 2, 146);
INSERT INTO public.planet VALUES (7, 'Urano', false, true, 2, 28);
INSERT INTO public.planet VALUES (8, 'Neptuno', false, true, 2, 16);
INSERT INTO public.planet VALUES (9, 'Saffar', true, true, 1, 1);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1b', false, false, 5, 0);
INSERT INTO public.planet VALUES (11, '14 Andromedae b', false, false, 6, 0);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', true, false, 5, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Titawin', 'Titawin está en la constelación de Andrómeda, y está a unos 10 grados al este de la galaxia de Andrómeda. La estrella principal es bastante similar al Sol pero ligeramente más caliente y brillante, del tipo espectral F8V.', 3000, 'Binaria', 4, 2);
INSERT INTO public.star VALUES (2, 'El Sol', 'Es una esfera casi perfecta de plasma, con un movimiento convectivo interno que genera un campo magnético a través de un proceso de dinamo.', 4603, 'Enana Amarilla', 8, 3);
INSERT INTO public.star VALUES (3, 'Untuku', 'Estrella inventada, no hay estrellas nombradas en esta galaxia', 4643, 'enana blanca', NULL, 4);
INSERT INTO public.star VALUES (4, 'AE Aurigae', 'Esta estrella caliente y azul se encuentra actualmente a unos 1.500 años luz de la Tierra y es la responsable de iluminar la Nebulosa de la Estrella Llameante (IC 405), atravesándola a gran velocidad en lugar de haberse formado en ella.', 2000, 'Espectral O', NULL, 1);
INSERT INTO public.star VALUES (5, 'TRAPPIST-1', 'Es una estrella enana ultra-fría de tipo espectral M8 V (enana roja de tipo avanzado) localizada a 39,13 años luz en la constelación de acuario.', 7605, 'Enana ultra fria', 7, 3);
INSERT INTO public.star VALUES (6, '14 Andromedae', 'Estrella gigante de color naranja (tipo K0 III) ubicada a 248 años luz de la Tierra, en la constelación de Andrómeda. Esta estrella, a veces llamada Veritate, es apenas visible a simple vista y se aproxima a la Tierra con una velocidad de -60 km/s.', NULL, 'Gigante Roja', 1, 2);


--
-- Name: distand_from_sun_distand_from_sun_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.distand_from_sun_distand_from_sun_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: distand_from_sun distand_from_sun_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.distand_from_sun
    ADD CONSTRAINT distand_from_sun_name_key UNIQUE (name);


--
-- Name: distand_from_sun distand_from_sun_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.distand_from_sun
    ADD CONSTRAINT distand_from_sun_pkey PRIMARY KEY (distand_from_sun_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: distand_from_sun distand_from_sun_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.distand_from_sun
    ADD CONSTRAINT distand_from_sun_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

