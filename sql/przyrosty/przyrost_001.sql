-- PRZYROST 001: wyniki ME (K) w PR 2026
-- (2026-12-21 14:07) – zmiany w bazie sports względem przyrostu 000 (000 = stan bazy przed pierwszym przyrostem).
-- Plik generuje generatory/przyrost.py. Przyrosty wykonywać PO KOLEI, bez pomijania (lista: sql/przyrosty/lista.txt).
--
-- JAK (psql / PSQL Tool w pgAdminie, baza sports):
--   1) PRÓBA – nic nie zapisuje (na końcu ROLLBACK); sprawdź, czy nie ma błędów i czy KONTROLA na końcu pokazuje same OK:
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_001.sql'
--   2) ZAPIS – to samo, ale na końcu liczniki IDENTITY (setval) i COMMIT:
--        \set zapisz
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_001.sql'
--        \unset zapisz
-- Wszystko w jednej transakcji: błąd w dowolnym kroku = nic nie zostaje zapisane.
--
-- ZMIANY (wiersze):
--   competition          nowe     1   zmienione     0   usunięte     0
--   result               nowe     4   zmienione     0   usunięte     0
--
-- Dane nowych i zmienionych wierszy są niżej, w blokach COPY … FROM STDIN (dosłownie linie z import/*.csv, zakończone \.).
\set ON_ERROR_STOP on
\set enc_przed :ENCODING
\encoding UTF8
BEGIN;

-- competition: nowe 1, zmienione 0
CREATE TEMP TABLE s_competition ON COMMIT DROP AS SELECT id, event_id, discipline_event_id, gender, kind, note FROM competition WITH NO DATA;
COPY s_competition (id, event_id, discipline_event_id, gender, kind, note) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
3863;1248;141;W;OFFICIAL;
\.
-- result: nowe 4, zmienione 0
CREATE TEMP TABLE s_result ON COMMIT DROP AS SELECT id, competition_id, country_id, team_suffix, club_or_team, stage, place, status, score, note FROM result WITH NO DATA;
COPY s_result (id, competition_id, country_id, team_suffix, club_or_team, stage, place, status, score, note) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
15368;3863;214;;;FINAL;1;OK;28:18;
15369;3863;241;;;FINAL;2;OK;28:18;
15370;3863;269;;;PLACEMENT;3;OK;41:38 pd.;
15371;3863;243;;;PLACEMENT;4;OK;41:38 pd.;
\.

-- usunięte wiersze tabel bez „dzieci” (gospodarze, wyniki) – od razu
-- unikalne nazwy wierszy zmienianych lub usuwanych – tymczasowy przedrostek (żeby nowe nazwy nie zderzyły się ze starymi)
-- nowe i zmienione wiersze – od rodziców do dzieci (kolejność kluczy obcych)
INSERT INTO competition (id, event_id, discipline_event_id, gender, kind, note) SELECT id, event_id, discipline_event_id, gender, kind, note FROM s_competition
ON CONFLICT (id) DO UPDATE SET event_id = EXCLUDED.event_id, discipline_event_id = EXCLUDED.discipline_event_id, gender = EXCLUDED.gender, kind = EXCLUDED.kind, note = EXCLUDED.note;
INSERT INTO result (id, competition_id, country_id, team_suffix, club_or_team, stage, place, status, score, note) SELECT id, competition_id, country_id, team_suffix, club_or_team, stage, place, status, score, note FROM s_result
ON CONFLICT (id) DO UPDATE SET competition_id = EXCLUDED.competition_id, country_id = EXCLUDED.country_id, team_suffix = EXCLUDED.team_suffix, club_or_team = EXCLUDED.club_or_team, stage = EXCLUDED.stage, place = EXCLUDED.place, status = EXCLUDED.status, score = EXCLUDED.score, note = EXCLUDED.note;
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
\echo 'ZAPISANO przyrost 001'
\else
ROLLBACK;
\echo 'PROBA przyrostu 001 - nic nie zapisano (ROLLBACK)'
\endif
\encoding :enc_przed
