-- PRZYROST 004: eu+ Angola, Mozambik, Gwinea Bissau, WZP + dopiski fed_note (Puchar Portugalii, ligi FFF w Afryce Płn.)
-- (2026-12-22 09:20) – zmiany w bazie sports względem przyrostu 003 (000 = stan bazy przed pierwszym przyrostem).
-- Plik generuje generatory/przyrost.py. Przyrosty wykonywać PO KOLEI, bez pomijania (lista: sql/przyrosty/lista.txt).
--
-- JAK (psql / PSQL Tool w pgAdminie, baza sports):
--   1) PRÓBA – nic nie zapisuje (na końcu ROLLBACK); sprawdź, czy nie ma błędów i czy KONTROLA na końcu pokazuje same OK:
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_004.sql'
--   2) ZAPIS – to samo, ale na końcu liczniki IDENTITY (setval) i COMMIT:
--        \set zapisz
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_004.sql'
--        \unset zapisz
-- Wszystko w jednej transakcji: błąd w dowolnym kroku = nic nie zostaje zapisane.
--
-- ZMIANY (wiersze):
--   country              nowe     0   zmienione     7   usunięte     0
--
-- Dane nowych i zmienionych wierszy są niżej, w blokach COPY … FROM STDIN (dosłownie linie z import/*.csv, zakończone \.).
\set ON_ERROR_STOP on
\set enc_przed :ENCODING
\encoding UTF8
BEGIN;

-- country: nowe 0, zmienione 7
CREATE TEMP TABLE s_country ON COMMIT DROP AS SELECT id, continent, name, path_flag, part_of, status, note, parent_id, tags, fed_olympic, fed_football, fed_athletic, fed_other, fed_note, ioc_code, fifa_code, code FROM country WITH NO DATA;
COPY s_country (id, continent, name, path_flag, part_of, status, note, parent_id, tags, fed_olympic, fed_football, fed_athletic, fed_other, fed_note, ioc_code, fifa_code, code) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
16;AFRICA;Algieria;piktogramy/flagi/algieria.svg;;;kody MKOl: AGR (IO 1964), AGL (IO 1968 L);;"{""eu+""}";;;;;Piłka nożna: do 1962 trzy ligi regionalne FFF (Algier, Oran, Konstantyna) | Puchar Afryki Płn. 1930–1956 i Mistrz Afryki Płn. (ULNAF w ramach FFF);ALG;ALG;ALG
17;AFRICA;Angola;piktogramy/flagi/angola.svg;;;kody MKOl: ANO (IO as referenced in IAAF World Championships Beijing 2015 Statistics Handbook);;"{""eu+""}";;;;;Piłka nożna: kluby w Pucharze Portugalii 1958–1974;ANG;ANG;ANG
33;AFRICA;Gwinea Bissau;piktogramy/flagi/gwinea_bissau.svg;;;;;"{""eu+""}";;;;;Piłka nożna: kluby w Pucharze Portugalii 1958–1974;GBS;GNB;GBS
45;AFRICA;Maroko;piktogramy/flagi/maroko.svg;;;kody MKOl: MRC (IO 1964);;"{""eu+""}";MKOL / ANOCA;FIFA / CAF;WA / CAA;PNE/ep;Siatkówka (Eurpejskie Puchary): 1959/60 - 1965/66 | Rugby: FIRA (1956-1999), PNE 2003 (3.) | Piłka nożna: do 1956 liga regionalna FFF | Puchar Afryki Płn. 1930–1956 i Mistrz Afryki Płn. (ULNAF w ramach FFF);MAR;MAR;MAR
48;AFRICA;Mozambik;piktogramy/flagi/mozambik.svg;;;;;"{""eu+""}";;;;;Piłka nożna: kluby w Pucharze Portugalii 1958–1974;MOZ;MOZ;MOZ
53;AFRICA;Republika Zielonego Przylądka;piktogramy/flagi/republika_zielonego_przyladka.svg;;;kody MKOl: CVD (inne źródła);;"{""eu+""}";;;;;Piłka nożna: kluby w Pucharze Portugalii 1958–1974;CPV;CPV;CPV
69;AFRICA;Tunezja;piktogramy/flagi/tunezja.svg;;;;;"{""eu+""}";MKOL / ANOCA;FIFA / CAF;WA / CAA;ME/ep;Siatkówka ME: 1958 (16.), Siatkówka: (Eurpojskie Puchary): 1960/61 | Rugby: FIRA (1975-1999) | Piłka nożna: do 1956 liga regionalna FFF | Puchar Afryki Płn. 1930–1956 i Mistrz Afryki Płn. (ULNAF w ramach FFF);TUN;TUN;TUN
\.

-- usunięte wiersze tabel bez „dzieci” (gospodarze, wyniki) – od razu
-- unikalne nazwy wierszy zmienianych lub usuwanych – tymczasowy przedrostek (żeby nowe nazwy nie zderzyły się ze starymi)
-- nowe i zmienione wiersze – od rodziców do dzieci (kolejność kluczy obcych)
INSERT INTO country (id, continent, name, path_flag, part_of, status, note, parent_id, tags, fed_olympic, fed_football, fed_athletic, fed_other, fed_note, ioc_code, fifa_code, code) SELECT id, continent, name, path_flag, part_of, status, note, parent_id, tags, fed_olympic, fed_football, fed_athletic, fed_other, fed_note, ioc_code, fifa_code, code FROM s_country
ON CONFLICT (id) DO UPDATE SET continent = EXCLUDED.continent, name = EXCLUDED.name, path_flag = EXCLUDED.path_flag, part_of = EXCLUDED.part_of, status = EXCLUDED.status, note = EXCLUDED.note, parent_id = EXCLUDED.parent_id, tags = EXCLUDED.tags, fed_olympic = EXCLUDED.fed_olympic, fed_football = EXCLUDED.fed_football, fed_athletic = EXCLUDED.fed_athletic, fed_other = EXCLUDED.fed_other, fed_note = EXCLUDED.fed_note, ioc_code = EXCLUDED.ioc_code, fifa_code = EXCLUDED.fifa_code, code = EXCLUDED.code;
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
\echo 'ZAPISANO przyrost 004'
\else
ROLLBACK;
\echo 'PROBA przyrostu 004 - nic nie zapisano (ROLLBACK)'
\endif
\encoding :enc_przed
