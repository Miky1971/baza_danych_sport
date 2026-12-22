-- PRZYROST 005: tagi eu: eu/eu-/eu+/eu. + er/er+ (nowy podzial), opisy fed_note
-- (2026-12-22 14:52) – zmiany w bazie sports względem przyrostu 004 (000 = stan bazy przed pierwszym przyrostem).
-- Plik generuje generatory/przyrost.py. Przyrosty wykonywać PO KOLEI, bez pomijania (lista: sql/przyrosty/lista.txt).
--
-- JAK (psql / PSQL Tool w pgAdminie, baza sports):
--   1) PRÓBA – nic nie zapisuje (na końcu ROLLBACK); sprawdź, czy nie ma błędów i czy KONTROLA na końcu pokazuje same OK:
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_005.sql'
--   2) ZAPIS – to samo, ale na końcu liczniki IDENTITY (setval) i COMMIT:
--        \set zapisz
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_005.sql'
--        \unset zapisz
-- Wszystko w jednej transakcji: błąd w dowolnym kroku = nic nie zostaje zapisane.
--
-- ZMIANY (wiersze):
--   country              nowe     0   zmienione    57   usunięte     0
--   tag                  nowe     4   zmienione     2   usunięte     0
--
-- Dane nowych i zmienionych wierszy są niżej, w blokach COPY … FROM STDIN (dosłownie linie z import/*.csv, zakończone \.).
\set ON_ERROR_STOP on
\set enc_przed :ENCODING
\encoding UTF8
BEGIN;

-- country: nowe 0, zmienione 57
CREATE TEMP TABLE s_country ON COMMIT DROP AS SELECT id, continent, name, path_flag, part_of, status, note, parent_id, tags, fed_olympic, fed_football, fed_athletic, fed_other, fed_note, ioc_code, fifa_code, code FROM country WITH NO DATA;
COPY s_country (id, continent, name, path_flag, part_of, status, note, parent_id, tags, fed_olympic, fed_football, fed_athletic, fed_other, fed_note, ioc_code, fifa_code, code) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
4;EUROPE;Europa;piktogramy/flagi/europa.svg;;drużyna kontynentu / obszaru;;;"{""eu+""}";;;;;LA: drużyna Europy w Pucharze Świata IAAF (od 1977) i Pucharze Kontynentalnym;;;EUR
16;AFRICA;Algieria;piktogramy/flagi/algieria.svg;;;kody MKOl: AGR (IO 1964), AGL (IO 1968 L);;"{""er+""}";;;;;Piłka nożna: do 1962 trzy ligi regionalne FFF (Algier, Oran, Konstantyna) | Puchar Afryki Płn. 1930–1956 i Mistrz Afryki Płn. (ULNAF w ramach FFF) | Piłka nożna: kluby w Pucharze Francji (SCU El Biar – Reims 2:0, 1957);ALG;ALG;ALG
17;AFRICA;Angola;piktogramy/flagi/angola.svg;;;kody MKOl: ANO (IO as referenced in IAAF World Championships Beijing 2015 Statistics Handbook);;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Portugalii 1958–1974;ANG;ANG;ANG
22;AFRICA;Ceuta i Melilla;piktogramy/flagi/ceuta_i_melilla.svg;Hiszpania;miasta w Maroko Hiszpańskim;;;"{""eu."",""er""}";;;;;Piłka nożna: kluby w ligach hiszpańskich (do Segunda División) i Pucharze Króla | Piłka nożna: klub z Ceuty w 1/4 Pucharu Hiszpanii 1943 (z FC Barcelona);;;CEM
33;AFRICA;Gwinea Bissau;piktogramy/flagi/gwinea_bissau.svg;;;;;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Portugalii 1958–1974;GBS;GNB;GBS
45;AFRICA;Maroko;piktogramy/flagi/maroko.svg;;;kody MKOl: MRC (IO 1964);;"{""eu+"",""er""}";MKOL / ANOCA;FIFA / CAF;WA / CAA;PNE/ep;Siatkówka (Eurpejskie Puchary): 1959/60 - 1965/66 | Rugby: FIRA (1956-1999), PNE 2003 (3.) | Piłka nożna: do 1956 liga regionalna FFF | Puchar Afryki Płn. 1930–1956 i Mistrz Afryki Płn. (ULNAF w ramach FFF) | Piłka nożna: Atlético Tetuán w Primera División 1951/52 (16.) | Piłka nożna: kluby w Pucharze Francji 1954–1956;MAR;MAR;MAR
48;AFRICA;Mozambik;piktogramy/flagi/mozambik.svg;;;;;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Portugalii 1958–1974 | Piłka nożna: Ferroviário Lourenço Marques w 1/8 Pucharu Portugalii 1970/71;MOZ;MOZ;MOZ
53;AFRICA;Republika Zielonego Przylądka;piktogramy/flagi/republika_zielonego_przyladka.svg;;;kody MKOl: CVD (inne źródła);;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Portugalii 1958–1974 | Piłka nożna: Mindelense w 1/8 Pucharu Portugalii 1970/71;CPV;CPV;CPV
54;AFRICA;Reunion;piktogramy/flagi/reunion.svg;Francja;ter. zależne Francji;;;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Francji (od 7. rundy) | Piłka nożna: JS Saint-Pierroise w 1/16 Pucharu Francji 2019/20;;;REU
66;AFRICA;Tanger W.M.;piktogramy/flagi/tanger_w_m.svg;Maroko;wolne miasto, 1923-1956 pod kontrolą międzynarodową, 1940-45 zajmowany przez Hiszpanię;;;"{""eu."",""er+""}";;;;;Piłka nożna: EHA Tánger w Segunda División 1939/40, UD España Tánger w Segunda División 1953–1956;;;TNG
69;AFRICA;Tunezja;piktogramy/flagi/tunezja.svg;;;;;"{""eu+"",""er+""}";MKOL / ANOCA;FIFA / CAF;WA / CAA;ME/ep;Siatkówka ME: 1958 (16.), Siatkówka: (Eurpojskie Puchary): 1960/61 | Rugby: FIRA (1975-1999) | Piłka nożna: do 1956 liga regionalna FFF | Puchar Afryki Płn. 1930–1956 i Mistrz Afryki Płn. (ULNAF w ramach FFF) | Piłka nożna: kluby w Pucharze Francji 1954–1956;TUN;TUN;TUN
85;SOUTH_AMERICA;Gujana Francuska;piktogramy/flagi/gujana_francuska.svg;Francja;ter. zależne Francji;;;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Francji (od 7. rundy) | Piłka nożna: Geldar Kourou w 1/16 Pucharu Francji 1989;;;GYF
93;NORTH_AMERICA;Grenlandia;piktogramy/flagi/grenlandia.svg;Dania;ter. zależne Danii;;;"{""eu.""}";;;;;;;;GRL
99;NORTH_AMERICA;Saint-Pierre i Miquelon;piktogramy/flagi/saint_pierre_i_miquelon.svg;Francja;ter. zależne Francji;;;"{""er+""}";;;;;Piłka nożna: od 2018/19 w Pucharze Francji (tylko rundy regionalne);;;SPM
111;CENTRAL_AMERICA;Gwadelupa;piktogramy/flagi/gwadelupa.svg;Francja;ter. zależne Francji;;;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Francji (od 7. rundy);;;GLP
119;CENTRAL_AMERICA;Martynika;piktogramy/flagi/martynika.svg;Francja;ter. zależne Francji;;;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Francji (od 7. rundy);;;MTQ
128;CENTRAL_AMERICA;St.Martin (Fr.);piktogramy/flagi/st_martin_fr.svg;Francja;ter. zależne Francji;;;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Francji (od 7. rundy);;;SMN
134;ASIA;Abchazja;piktogramy/flagi/abchazja.svg;Gruzja;państwo nieuznawane (tylko: Rosja, Syria, Nikaragua i Wenezuela);;;"{""eu+"",""er+""}";;;;nO;NKO istnieje, ale nie jest uznany przez MKOL | Futsal: europa UEFS | Piłka nożna: Dinamo Suchumi w 1. lidze ZSRR 1990–1991;;;ABK
135;ASIA;Adżaria;piktogramy/flagi/adzaria.svg;Gruzja;terytorium autonomiczne;;;"{""eu."",""er+""}";;;;;Piłka nożna: Dinamo Batumi w 1. lidze ZSRR (lata 80.), w najwyższej lidze Gruzji;;;ADJ
147;ASIA;Cypr Płn.;piktogramy/flagi/cypr_pln.svg;Turcja;państwo nieuznawane (tylko: Turcja);;;"{""eu+""}";;;;nO;NKO istnieje, ale nie jest uznany przez MKOL | Futsal: europa UEFS | WPA World Pool Association - bilard | UmdB Union Mondiale de Billard | Piłka nożna: do 1955 kluby w lidze Cypru, Çetinkaya mistrz Cypru 1951;;;NCY
149;ASIA;Górski Karabach;piktogramy/flagi/gorski_karabach.svg;Azerbejdżan;od 1991, nieuznawane całkowicie;;;"{""eu."",""er+""}";;;;;Piłka nożna: Karabach Stepanakert w 2. lidze ZSRR (3. poziom) 1978–1991;;;NKR
164;ASIA;Kirgistan;piktogramy/flagi/kirgistan.svg;;;;;"{""er+""}";;;;;Piłka nożna: Alga Frunze w 1. lidze ZSRR (od 1971);KGZ;KGZ;KGZ
180;ASIA;Palestyna;piktogramy/flagi/palestyna.svg;Izrael;status nieustalony;;;"{""eu.""}";;;;;;PLE;PLE;PLE
184;ASIA;Tadżykistan;piktogramy/flagi/tadzykistan.svg;;;;;"{""er""}";;;;;Piłka nożna: Pamir Duszanbe w najwyższej lidze ZSRR (1989–1991);TJK;TJK;TJK
189;ASIA;Turkmenistan;piktogramy/flagi/turkmenistan.svg;;;;;"{""er+""}";;;;;Piłka nożna: Köpetdag Aszchabad w 1. lidze ZSRR (1970–1974, 1976–1979);TKM;TKM;TKM
191;ASIA;Uzbekistan;piktogramy/flagi/uzbekistan.svg;;;;;"{""er""}";;;;;Piłka nożna: Pachtakor Taszkent w najwyższej lidze ZSRR;UZB;UZB;UZB
198;EUROPE;Anglia / WB;piktogramy/flagi/anglia_wb_bandera.svg;;;;0;"{""eu-""}";MKOL / OEC;FIFA / UEFA;WA / EA;;;;;
201;EUROPE;Berlin Zachodni;piktogramy/flagi/berlin_zachodni.svg;Niemcy / RFN;miasto oddzielone od macierzystych Niemiec;;;"{""eu.""}";;;;;;;;WBE
203;EUROPE;Bohemia;piktogramy/flagi/bohemia.svg;;;;210;"{""eu-"",""os""}";;;;;IO: 1900, 1908, 1912 | Hokej: ME 1911 (1.), 1914 (1.) | Piłka nożna: UIAFA 1909–1912, ME UIAFA 1911 (1.);BOH;;BOH
208;EUROPE;CzechoSłowacja;piktogramy/flagi/czechoslowacja.svg;;;kody MKOl: CSL (IO 1956 Z), CZE (IO 1960 Z), CSV (IO 1960 L), CZS (IO 1964 L), CHE (IO 1968 L);210;"{""eu-"",""os""}";;;;;;TCH;TCH;TCH
210;EUROPE;Czechy / CS;piktogramy/flagi/czechy_cs.svg;;;;0;"{""eu-"",""os""}";MKOL / OEC;FIFA / UEFA;WA / EA;;;;;
215;EUROPE;Galicja;piktogramy/flagi/galicja.svg;Hiszpania;obszar separatystyczny;;;"{""eu+""}";;;;nO;Futsal:  świat AMF / europa UEFS;;;GAL
216;EUROPE;Galicja i Lodomeria;piktogramy/flagi/galicja_i_lodomeria.svg;Austria;region Austro-Węgier;;;"{""eu+""}";;UIAFA;;;1772-1918 Królestwo Galicji i Lodomerii (Austriacka Galicja lub Austriacka Polska) | ZFP Związek Footballistów Polskich 1912 przyjęty do UIAFA;;;GLO
217;EUROPE;Gagauzja;piktogramy/flagi/gagauzja.svg;Mołdawia;terytorium autonomiczne;;;"{""eu.""}";;;;;;;;GAG
218;EUROPE;Gdańsk W.M.;piktogramy/flagi/gdansk_w_m.svg;Polska / Niemcy;wolne miasto;;;"{""eu.""}";;;;;;;;DAN
221;EUROPE;Guernsey / WN;piktogramy/flagi/guernsey_wn.svg;Anglia / WB;ter. zależne od WB (W.Normandzkie);;;"{""eu+""}";;;;O;ITTF tenis stołowy | TWIF Międzynarodowa Federacja Przeciągania Liny (d. WN) | WS World Squash | FIDE szachy | ICC Międzynarodowa Rada Krykieta;;;GGY
227;EUROPE;Jersey;piktogramy/flagi/jersey.svg;Anglia / WB;ter. zależne od WB (W.Normandzkie);;;"{""eu+""}";;;;O;ISA surfing | ITTF tenis stołowy | WS World Squash | IBF International Bowling Federation (d.FIB, potem WB) | FIDE szachy | ICC Międzynarodowa Rada Krykieta;;;JEY
228;EUROPE;Jugosławia;piktogramy/flagi/jugoslawia.svg;;;kody MKOl: JUG (IO 1956–1960, 1968 Z), YUS (IO 1964 L);254;"{""eu-""}";;;;;;YUG;YUG;YUG
229;EUROPE;Katalonia;piktogramy/flagi/katalonia.svg;Hiszpania;obszar separatystyczny;;;"{""eu+""}";;;;FIRA;NKO istnieje, ale nie jest uznany przez MKOL | Rugby Union: 1934 członek założyciel FIRA (od 1999 Rugby Europe), 1941 relegowany po wojnie domowej w Hiszpani obecnie walczy o przywrócenie do Rugby Europe | IBF International Bowling Federation (d.FIB, potem WB) | WL World Lacrosse (d. FoIL) | IRF Międzynarodowa Federacja Rakietbola | Futsal:  świat AMF / europa UEFS, EFF;;;CAT
231;EUROPE;Kraj Basków;piktogramy/flagi/kraj_baskow.svg;Hiszpania;obszar separatystyczny;;;"{""eu+""}";;;;O;TWIF Międzynarodowa Federacja Przeciągania Liny | IRF Międzynarodowa Federacja Rakietbola | Rugby Union nie jest członkiem ani World Rugby, ani Rugby EUrope, ale rozgrywa mecze z innymi reprezentacjami | Futsal:  świat AMF / europa UEFS;;;BAS
239;EUROPE;Monako;piktogramy/flagi/monako.svg;;;;;"{""eu+"",""sm""}";MKOL / OEC;;WA / EA;;OEC, European Athletics | Igrzyska Małych Państw Europy;MON;;MON
240;EUROPE;Naddniestrze;piktogramy/flagi/naddniestrze.svg;Mołdawia;państwo nieuznawane (Transnistria) przez wszystkich;;;"{""eu.""}";;;;;;;;TRN
242;EUROPE;Niemcy / RFN;piktogramy/flagi/niemcy_rfn.svg;;;;0;"{""eu-"",""os""}";MKOL / OEC;FIFA / UEFA;WA / EA;;;;;
247;EUROPE;RFN;piktogramy/flagi/rfn.svg;;;kody MKOl: ALL (IO 1968 Z), ALE (IO 1968 L), GER (IO 1972–1976), EUA (IO 1956–1964, wspólna reprezentacja Niemiec);242;"{""eu-""}";;;;;;FRG;FRG;FRG
249;EUROPE;Rosja / ZSRR;piktogramy/flagi/rosja_zsrr.svg;;;;0;"{""eu-""}";MKOL / OEC;FIFA / UEFA;WA / EA;;;;;
254;EUROPE;Serbia / YU;piktogramy/flagi/serbia_yu.svg;;;;0;"{""eu-""}";MKOL / OEC;FIFA / UEFA;WA / EA;;;;;
255;EUROPE;Serbia i Czarnogóra;piktogramy/flagi/serbia_i_czarnogora.svg;;;;254;"{""eu-""}";;;;;;SCG;SCG;SCG
261;EUROPE;Śląsk;piktogramy/flagi/slask.svg;Polska / Czechy;obszar separatystyczny;;;"{""eu."",""os""}";;;;;;;;SIL
262;EUROPE;Triest W.M.;piktogramy/flagi/triest_w_m.svg;Włochy;wolne miasto;;;"{""eu.""}";;;;;;;;TRS
264;EUROPE;Watykan;piktogramy/flagi/watykan.svg;;;;;"{""eu+"",""sm+""}";;;;O;jedyne suwerenne państwo które mogło by być uznane przez MKOL bez problemów | 2019 Athletica Vaticana 2021 należy do UCI, WT (Taekwondo), FID (Federacja Padla nieolimpijska) | 2023 posiada drużyny Krykieta i Sportów Parolimpijskich | w planach: szermierka, koszykówka i piłka nożna. Żeby startować w IO musi należeć do 5ciu federacji sportowych i posiadać NKO. 2024 CSE (Mistrzostwach Małych Państw Europy w LA). Żeby startować w GSSE (Igrzyska Małych Państw Europy) musi posiadać NKO NKO. https://en.wikipedia.org/wiki/Vatican_Athletics;;;VAT
265;EUROPE;W.Alandzkie;piktogramy/flagi/w_alandzkie.svg;Finlandia;terytorium autonomiczne;;;"{""eu.""}";;;;;;;;ALA
266;EUROPE;W.Man;piktogramy/flagi/w_man.svg;Anglia / WB;ter. zależne od WB;;;"{""eu+""}";;;;O;WT (d.WTF) taekwondo | UmdB Union Mondiale de Billard | IBSF Międzynarodowa Federacja Bilarda i Snookera | WS World Squash | FIDE szachy | ICC Międzynarodowa Rada Krykieta;;;MAN
270;EUROPE;Wielka Brytania;piktogramy/flagi/wielka_brytania.svg;;;kody MKOl: GRB (IO 1956 Z – 1960), GBI (lekkoatletyka IO 1956, IO 1964);198;"{""eu-""}";;;;;IO/MŚ/ME jako Wielka Brytania (m.in. LA, hokej na lodzie);GBR;;GBR
272;EUROPE;WPN;piktogramy/flagi/wpn.svg;;;;249;"{""eu-""}";;;;;;EUN;CIS;EUN
273;EUROPE;ZSRR;piktogramy/flagi/zsrr.svg;;;kody MKOl: SOV (IO 1968 Z);249;"{""eu-""}";;;;;;URS;URS;URS
282;OCEANIA;Nowa Kaledonia;piktogramy/flagi/nowa_kaledonia.svg;Francja;ter. zależne Francji;;;"{""er+""}";;;;;Piłka nożna: kluby w Pucharze Francji (od 7. rundy);;NCL;NCL
286;OCEANIA;Polinezja Francuska (Tahiti);piktogramy/flagi/polinezja_francuska_tahiti.svg;Francja;ter. zależne Francji;;;"{""eu+"",""er+""}";onoc;FIFA / OFC;WA / OA;IO;NKO - jako członek stowarzyszony w Oceanii | IO 2024 współgospodarz: Surfing w Teahupo'o | Piłka nożna: kluby w Pucharze Francji (od 7. rundy);;TAH;TAH
\.
-- tag: nowe 4, zmienione 2
CREATE TEMP TABLE s_tag ON COMMIT DROP AS SELECT applies_to, code, short, note FROM tag WITH NO DATA;
COPY s_tag (applies_to, code, short, note) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
COUNTRY;eu-;Europa (dawne);dawne lub inne postacie członków UEFA (ZSRR, Jugosławia, CS, RFN, Bohemia, Wielka Brytania, wiersze grup)
COUNTRY;eu.;Europa (polityczne);byty polityczne związane z Europą, bez tagu sportowego
COUNTRY;er;rozgrywki krajowe;byt spoza Europy: kluby w najwyższej lidze lub co najmniej w 1/4 pucharu kraju federacji europejskiej (tag dodatkowy)
COUNTRY;er+;rozgrywki krajowe+;byt spoza Europy: inny udział klubów w rozgrywkach krajowych federacji europejskiej (tag dodatkowy)
COUNTRY;eu;Europa;członkowie UEFA (55 obecnych) oraz NRD i Saara
COUNTRY;eu+;Europa+;federacje europejskie inne niż UEFA lub federacje światowe (byt z Europy), starty w rozgrywkach europejskich
\.

-- usunięte wiersze tabel bez „dzieci” (gospodarze, wyniki) – od razu
-- unikalne nazwy wierszy zmienianych lub usuwanych – tymczasowy przedrostek (żeby nowe nazwy nie zderzyły się ze starymi)
-- nowe i zmienione wiersze – od rodziców do dzieci (kolejność kluczy obcych)
INSERT INTO country (id, continent, name, path_flag, part_of, status, note, parent_id, tags, fed_olympic, fed_football, fed_athletic, fed_other, fed_note, ioc_code, fifa_code, code) SELECT id, continent, name, path_flag, part_of, status, note, parent_id, tags, fed_olympic, fed_football, fed_athletic, fed_other, fed_note, ioc_code, fifa_code, code FROM s_country
ON CONFLICT (id) DO UPDATE SET continent = EXCLUDED.continent, name = EXCLUDED.name, path_flag = EXCLUDED.path_flag, part_of = EXCLUDED.part_of, status = EXCLUDED.status, note = EXCLUDED.note, parent_id = EXCLUDED.parent_id, tags = EXCLUDED.tags, fed_olympic = EXCLUDED.fed_olympic, fed_football = EXCLUDED.fed_football, fed_athletic = EXCLUDED.fed_athletic, fed_other = EXCLUDED.fed_other, fed_note = EXCLUDED.fed_note, ioc_code = EXCLUDED.ioc_code, fifa_code = EXCLUDED.fifa_code, code = EXCLUDED.code;
INSERT INTO tag (applies_to, code, short, note) SELECT applies_to, code, short, note FROM s_tag
ON CONFLICT (applies_to, code) DO UPDATE SET short = EXCLUDED.short, note = EXCLUDED.note;
-- usunięte wiersze pozostałych tabel – od dzieci do rodziców

-- KONTROLA: liczba wierszy w tabelach = liczba wierszy w import/*.csv w chwili tworzenia przyrostu
SELECT 'country' AS tabela, (SELECT count(*) FROM country) AS w_bazie, 294 AS w_plikach, CASE WHEN (SELECT count(*) FROM country) = 294 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'tag' AS tabela, (SELECT count(*) FROM tag) AS w_bazie, 28 AS w_plikach, CASE WHEN (SELECT count(*) FROM tag) = 28 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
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
\echo 'ZAPISANO przyrost 005'
\else
ROLLBACK;
\echo 'PROBA przyrostu 005 - nic nie zapisano (ROLLBACK)'
\endif
\encoding :enc_przed
