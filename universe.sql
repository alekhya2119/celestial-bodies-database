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
-- Name: celestial_body_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.celestial_body_type (
    celestial_body_type_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text NOT NULL,
    is_luminous boolean DEFAULT false NOT NULL
);


ALTER TABLE public.celestial_body_type OWNER TO freecodecamp;

--
-- Name: celestial_body_type_celestial_body_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.celestial_body_type_celestial_body_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.celestial_body_type_celestial_body_type_id_seq OWNER TO freecodecamp;

--
-- Name: celestial_body_type_celestial_body_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.celestial_body_type_celestial_body_type_id_seq OWNED BY public.celestial_body_type.celestial_body_type_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    galaxy_type character varying(50),
    age_in_millions_of_years integer,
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_in_km integer,
    distance_from_planet numeric(10,2),
    is_spherical boolean DEFAULT true NOT NULL,
    description text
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50),
    distance_from_star numeric(10,2),
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL,
    description text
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer,
    temperature_in_kelvin integer,
    is_spherical boolean NOT NULL,
    description text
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
-- Name: celestial_body_type celestial_body_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_body_type ALTER COLUMN celestial_body_type_id SET DEFAULT nextval('public.celestial_body_type_celestial_body_type_id_seq'::regclass);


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
-- Data for Name: celestial_body_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.celestial_body_type VALUES (1, 'Galaxy', 'A large collection of stars, gas, dust, and dark matter', false);
INSERT INTO public.celestial_body_type VALUES (2, 'Star', 'A celestial body that produces light through nuclear fusion', true);
INSERT INTO public.celestial_body_type VALUES (3, 'Planet', 'A celestial body that orbits a star', false);
INSERT INTO public.celestial_body_type VALUES (4, 'Moon', 'A natural satellite that orbits a planet', false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 'Spiral', 13600, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major spiral galaxy to the Milky Way', 'Spiral', 10000, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral galaxy in the Local Group', 'Spiral', 12000, false);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Giant elliptical galaxy in the Virgo Cluster', 'Elliptical', 13000, true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Interacting spiral galaxy', 'Spiral', 12000, false);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Galaxy with a prominent dust lane', 'Spiral', 13000, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3475, 384400.00, true, 'Natural satellite of Earth');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, 9376.00, false, 'Inner moon of Mars');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, 23463.00, false, 'Outer moon of Mars');
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 421700.00, true, 'Volcanically active moon of Jupiter');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3122, 671100.00, true, 'Icy moon of Jupiter');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, 1070400.00, true, 'Largest moon in the solar system');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4821, 1882700.00, true, 'Large icy moon of Jupiter');
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 167, 181400.00, false, 'Small moon of Jupiter');
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 140, 11461000.00, false, 'Irregular moon of Jupiter');
INSERT INTO public.moon VALUES (10, 'Titan', 6, 5150, 1221870.00, true, 'Largest moon of Saturn');
INSERT INTO public.moon VALUES (11, 'Enceladus', 6, 504, 238000.00, true, 'Icy moon with water plumes');
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 396, 185540.00, true, 'Moon with a large impact crater');
INSERT INTO public.moon VALUES (13, 'Tethys', 6, 1062, 294670.00, true, 'Icy moon of Saturn');
INSERT INTO public.moon VALUES (14, 'Dione', 6, 1123, 377400.00, true, 'Moon of Saturn');
INSERT INTO public.moon VALUES (15, 'Rhea', 6, 1528, 527040.00, true, 'Second-largest moon of Saturn');
INSERT INTO public.moon VALUES (16, 'Iapetus', 6, 1469, 3561300.00, true, 'Moon with contrasting hemispheres');
INSERT INTO public.moon VALUES (17, 'Titania', 7, 1578, 435910.00, true, 'Largest moon of Uranus');
INSERT INTO public.moon VALUES (18, 'Oberon', 7, 1523, 583520.00, true, 'Outer major moon of Uranus');
INSERT INTO public.moon VALUES (19, 'Ariel', 7, 1158, 190900.00, true, 'Moon of Uranus');
INSERT INTO public.moon VALUES (20, 'Triton', 8, 2707, 354760.00, true, 'Largest moon of Neptune');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 0.39, false, true, 'Closest planet to the Sun');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 0.72, false, true, 'Second planet from the Sun');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 1.00, true, true, 'Our home planet');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 1.52, false, true, 'The red planet');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 5.20, false, true, 'Largest planet in our solar system');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 9.58, false, true, 'Planet known for its rings');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 19.20, false, true, 'Ice giant planet');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 30.05, false, true, 'Most distant planet from the Sun');
INSERT INTO public.planet VALUES (9, 'Andromeda Planet A', 2, 'Terrestrial', 1.20, false, true, 'Fictional planet for database practice');
INSERT INTO public.planet VALUES (10, 'Triangulum Planet A', 3, 'Gas Giant', 4.50, false, true, 'Fictional planet for database practice');
INSERT INTO public.planet VALUES (11, 'M87 Planet A', 4, 'Terrestrial', 0.85, false, true, 'Fictional planet for database practice');
INSERT INTO public.planet VALUES (12, 'Whirlpool Planet A', 5, 'Ice Giant', 12.40, false, true, 'Fictional planet for database practice');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 4600, 5778, true, 'Star at the center of our solar system');
INSERT INTO public.star VALUES (2, 'Alpha Andromedae', 2, 60, 13800, true, 'Bright star in the constellation Andromeda');
INSERT INTO public.star VALUES (3, 'Triangulum Star A', 3, 5000, 6000, true, 'Sample star associated with Triangulum');
INSERT INTO public.star VALUES (4, 'M87 Star A', 4, 8000, 4500, true, 'Sample star associated with Messier 87');
INSERT INTO public.star VALUES (5, 'Whirlpool Star A', 5, 3000, 7000, true, 'Sample star associated with Whirlpool');
INSERT INTO public.star VALUES (6, 'Sombrero Star A', 6, 4000, 5500, true, 'Sample star associated with Sombrero');


--
-- Name: celestial_body_type_celestial_body_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.celestial_body_type_celestial_body_type_id_seq', 4, true);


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
-- Name: celestial_body_type celestial_body_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_body_type
    ADD CONSTRAINT celestial_body_type_name_key UNIQUE (name);


--
-- Name: celestial_body_type celestial_body_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_body_type
    ADD CONSTRAINT celestial_body_type_pkey PRIMARY KEY (celestial_body_type_id);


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

