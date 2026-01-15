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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    size numeric,
    description text,
    has_life boolean,
    is_spherical boolean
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
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    size numeric,
    description text,
    has_life boolean,
    is_spherical boolean,
    planet_id integer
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
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    size numeric,
    description text,
    has_life boolean,
    is_spherical boolean,
    star_id integer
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
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    size numeric,
    description text,
    has_life boolean,
    is_spherical boolean,
    galaxy_id integer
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, '21P/Giacobini–Zinner', ' It was discovered by Michel Giacobini, who observed it in the constellation of Aquarius on 20 December 1900.');
INSERT INTO public.comet VALUES (2, '1P/Halley', 'It last appeared in the inner parts of the Solar System in 1986 and will next appear in mid-2061. Officially designated 1P/Halley, it is also commonly called Comet Halley, or sometimes simply Halley.');
INSERT INTO public.comet VALUES (3, '26P/Grigg–Skjellerup', 'The comet last came to perihelion (closest approach to the Sun) on 25 December 2023, but was 1.8 AU from Earth and only 31 degrees from the Sun.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', NULL, NULL, NULL, 'The galaxy containing the Sun and its Solar System, and therefore Earth.', true, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', NULL, NULL, NULL, 'Andromeda is the closest big galaxy to the Milky Way and is expected to collide with the Milky Way around 4.5 billion years from now.', false, false);
INSERT INTO public.galaxy VALUES (3, 'Antennae Galaxies', NULL, NULL, NULL, 'Two colliding galaxies.', NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Black Eye Galaxy', NULL, NULL, NULL, 'Also known as "Sleeping Beauty Galaxy.".', NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Comet Galaxy', NULL, NULL, NULL, 'The comet effect is caused by tidal stripping by its galaxy cluster, Abell 2667.', NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Paramecium Galaxy', NULL, NULL, NULL, 'It is included in the Atlas of Peculiar Galaxies in the category galaxies with detached segments.', NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', NULL, NULL, NULL, NULL, false, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', NULL, NULL, NULL, NULL, false, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', NULL, NULL, NULL, NULL, false, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (5, 'Europa', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (9, 'Himalia', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (10, 'Elara', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (11, 'Pasiphae', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (12, 'Sinope', NULL, NULL, NULL, NULL, false, false, 5);
INSERT INTO public.moon VALUES (13, 'Mimas', NULL, NULL, NULL, NULL, false, false, 6);
INSERT INTO public.moon VALUES (14, 'Enceladus', NULL, NULL, NULL, NULL, false, false, 6);
INSERT INTO public.moon VALUES (15, 'Tethys', NULL, NULL, NULL, NULL, false, false, 6);
INSERT INTO public.moon VALUES (16, 'Dione', NULL, NULL, NULL, NULL, false, false, 6);
INSERT INTO public.moon VALUES (17, 'Rhea', NULL, NULL, NULL, NULL, false, false, 6);
INSERT INTO public.moon VALUES (18, 'Ariel', NULL, NULL, NULL, NULL, false, false, 7);
INSERT INTO public.moon VALUES (19, 'Umbriel', NULL, NULL, NULL, NULL, false, false, 7);
INSERT INTO public.moon VALUES (20, 'Titania', NULL, NULL, NULL, NULL, false, false, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', NULL, NULL, NULL, 'Mercury is the planet nearest to the Sun, and the smallest planet in our solar system.', true, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', NULL, NULL, NULL, 'Venus is the second planet from the Sun, and the sixth largest planet.', true, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', NULL, NULL, NULL, 'Earth – our home planet – is the third planet from the Sun, and the fifth largest planet.', true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', NULL, NULL, NULL, 'Mars is the fourth planet from the Sun, and the seventh largest planet.', true, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', NULL, NULL, NULL, 'Jupiter is the fifth planet from the Sun, and the largest planet in our solar system.', false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', NULL, NULL, NULL, 'Saturn is the sixth planet from the Sun, the second largest planet in our solar system.', false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', NULL, NULL, NULL, 'Uranus is the seventh planet from the Sun, and the third largest planet in our solar system.', false, true, 1);
INSERT INTO public.planet VALUES (8, 'Proxima b', NULL, NULL, NULL, 'The lightest ever detected by radial velocity.', false, true, 7);
INSERT INTO public.planet VALUES (9, 'Proxima d', NULL, NULL, NULL, 'Close to the size of the Earth and in the habitable zone.', false, true, 7);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1b', NULL, NULL, NULL, 'Earth-sized exoplanet orbiting around the ultra-cool dwarf star TRAPPIST-1, located 40.7 light-years (12.5 parsecs) away from Earth in the constellation of Aquarius.', false, true, 8);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1c', NULL, NULL, NULL, 'It is the third most massive and third largest planet of the system, with about 131% the mass and 110% the radius of Earth.', false, true, 8);
INSERT INTO public.planet VALUES (12, 'Neptune', NULL, NULL, NULL, 'The eighth and most distant planet from the Sun, an ice giant known for its deep blue color, supersonic winds (over 1,200 mph), and powerful storms like the Great Dark Spot, appearing vivid blue due to methane in its atmosphere.', false, true, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', NULL, NULL, NULL, 'The only star in our solar system.', NULL, NULL, 1);
INSERT INTO public.star VALUES (2, 'Sirius', NULL, NULL, NULL, 'Brightest star in our night sky, in Canis Major.', NULL, NULL, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', NULL, NULL, NULL, 'A red supergiant in Orion.', NULL, NULL, 1);
INSERT INTO public.star VALUES (4, 'Polaris', NULL, NULL, NULL, 'The North Star, in Ursa Minor.', NULL, NULL, 1);
INSERT INTO public.star VALUES (5, 'Vega', NULL, NULL, NULL, 'A bright summer star in Lyra.', NULL, NULL, 1);
INSERT INTO public.star VALUES (6, 'Alpha Centauri', NULL, NULL, NULL, 'Our closest stellar neighbor system, in Centaurus.', NULL, NULL, 1);
INSERT INTO public.star VALUES (7, 'Proxima Centauri', NULL, NULL, NULL, 'Proxima Centauri is part of a triple-star system called Alpha Centauri, and the entire system orbits the center of the Milky Way galaxy.', NULL, NULL, 1);
INSERT INTO public.star VALUES (8, 'TRAPPIST-1', NULL, NULL, NULL, 'The star known as TRAPPIST-1 was discovered in 1999 by astronomer John Gizis and colleagues during a survey of close-by ultra-cool dwarf stars.', NULL, NULL, 1);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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

