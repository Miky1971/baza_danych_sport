-- PRZYROST 002: lp rodzin dyscyplin = numery ze strony (id tylko do połączeń)
-- (2026-12-21 22:10) – zmiany w bazie sports względem przyrostu 001 (000 = stan bazy przed pierwszym przyrostem).
-- Plik generuje generatory/przyrost.py. Przyrosty wykonywać PO KOLEI, bez pomijania (lista: sql/przyrosty/lista.txt).
--
-- JAK (psql / PSQL Tool w pgAdminie, baza sports):
--   1) PRÓBA – nic nie zapisuje (na końcu ROLLBACK); sprawdź, czy nie ma błędów i czy KONTROLA na końcu pokazuje same OK:
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_002.sql'
--   2) ZAPIS – to samo, ale na końcu liczniki IDENTITY (setval) i COMMIT:
--        \set zapisz
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_002.sql'
--        \unset zapisz
-- Wszystko w jednej transakcji: błąd w dowolnym kroku = nic nie zostaje zapisane.
--
-- ZMIANY (wiersze):
--   discipline_family    nowe     0   zmienione    28   usunięte     0
--
-- Dane nowych i zmienionych wierszy są niżej, w blokach COPY … FROM STDIN (dosłownie linie z import/*.csv, zakończone \.).
\set ON_ERROR_STOP on
\set enc_przed :ENCODING
\encoding UTF8
BEGIN;

-- discipline_family: nowe 0, zmienione 28
CREATE TEMP TABLE s_discipline_family ON COMMIT DROP AS SELECT id, lp, name, note FROM discipline_family WITH NO DATA;
COPY s_discipline_family (id, lp, name, note) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
3;3;Piłka nożna;
4;4;Piłka wodna;
5;5;Hokej na trawie;
6;6;Koszykówka;
7;7;Piłka ręczna;
8;8;Siatkówka;
9;9;Rugby;
10;10;Baseball;
11;11;Polo;
12;12;Futbol;
13;13;Hokej na rolkach;
14;14;Piłka rowerowa;
15;15;Piłka odbijana ręką;
16;16;Pozostałe;
17;17;Sporty motorowe;
21;21;Łyżwiarstwo;
22;22;Alpinizm;
23;23;Bobsleje;
24;24;Narciarstwo;
25;25;Skijöring;
31;31;Lekkoatletyka;
32;32;Pelota;
33;33;Pięciobój nowoczesny;
34;34;Sporty walki;
35;35;Sporty tenisowe;
36;36;Gry w kule;
61;61;Szachy;
99;99;Kuriozalne;
\.

-- usunięte wiersze tabel bez „dzieci” (gospodarze, wyniki) – od razu
-- unikalne nazwy wierszy zmienianych lub usuwanych – tymczasowy przedrostek (żeby nowe nazwy nie zderzyły się ze starymi)
-- nowe i zmienione wiersze – od rodziców do dzieci (kolejność kluczy obcych)
INSERT INTO discipline_family (id, lp, name, note) SELECT id, lp, name, note FROM s_discipline_family
ON CONFLICT (id) DO UPDATE SET lp = EXCLUDED.lp, name = EXCLUDED.name, note = EXCLUDED.note;
-- usunięte wiersze pozostałych tabel – od dzieci do rodziców

-- KONTROLA: liczba wierszy w tabelach = liczba wierszy w import/*.csv w chwili tworzenia przyrostu
SELECT 'country' AS tabela, (SELECT count(*) FROM country) AS w_bazie, 294 AS w_plikach, CASE WHEN (SELECT count(*) FROM country) = 294 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'tag' AS tabela, (SELECT count(*) FROM tag) AS w_bazie, 24 AS w_plikach, CASE WHEN (SELECT count(*) FROM tag) = 24 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'discipline_family' AS tabela, (SELECT count(*) FROM discipline_family) AS w_bazie, 30 AS w_plikach, CASE WHEN (SELECT count(*) FROM discipline_family) = 30 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'discipline' AS tabela, (SELECT count(*) FROM discipline) AS w_bazie, 93 AS w_plikach, CASE WHEN (SELECT count(*) FROM discipline) = 93 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'discipline_event' AS tabela, (SELECT count(*) FROM discipline_event) AS w_bazie, 367 AS w_plikach, CASE WHEN (SELECT count(*) FROM discipline_event) = 367 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'event_series' AS tabela, (SELECT count(*) FROM event_series) AS w_bazie, 125 AS w_plikach, CASE WHEN (SELECT count(*) FROM event_series) = 125 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'event' AS tabela, (SELECT count(*) FROM event) AS w_bazie, 2273 AS w_plikach, CASE WHEN (SELECT count(*) FROM event) = 2273 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'event_country_role' AS tabela, (SELECT count(*) FROM event_country_role) AS w_bazie, 2670 AS w_plikach, CASE WHEN (SELECT count(*) FROM event_country_role) = 2670 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'competition' AS tabela, (SELECT count(*) FROM competition) AS w_bazie, 3863 AS w_plikach, CASE WHEN (SELECT count(*) FROM competition) = 3863 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'result' AS tabela, (SELECT count(*) FROM result) AS w_bazie, 15371 AS w_plikach, CASE WHEN (SELECT count(*) FROM result) = 15371 THEN 'OK' ELSE 'ROZNICA' END AS kontrola;

\if :{?zapisz}
-- liczniki IDENTITY za największe id (jak w import.sql) – tylko przy zapisie, bo setval nie cofa się przy ROLLBACK
SELECT setval(pg_get_serial_sequence('country', 'id'), max(id)) FROM country;
SELECT setval(pg_get_serial_sequence('discipline_family', 'id'), max(id)) FROM discipline_family;
SELECT setval(pg_get_serial_sequence('discipline', 'id'), max(id)) FROM discipline;
SELECT setval(pg_get_serial_sequence('discipline_event', 'id'), max(id)) FROM discipline_event;
SELECT setval(pg_get_serial_sequence('event_series', 'id'), max(id)) FROM event_series;
SELECT setval(pg_get_serial_sequence('event', 'id'), max(id)) FROM event;
SELECT setval(pg_get_serial_sequence('competition', 'id'), max(id)) FROM competition;
SELECT setval(pg_get_serial_sequence('result', 'id'), max(id)) FROM result;
COMMIT;
\echo 'ZAPISANO przyrost 002'
\else
ROLLBACK;
\echo 'PROBA przyrostu 002 - nic nie zapisano (ROLLBACK)'
\endif
\encoding :enc_przed
