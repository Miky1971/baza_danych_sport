-- PRZYROST 006: score z punktu widzenia drużyny + konwencja zapisu: separator :, skróty przy wyniku (pd. k. pk. prz. w.o. los.+/los.- ann. powt.), w opisie najpierw drużyna, tematy rozdzielone |; DSQ: IO 1920, IA 1906, ZIO 2018 curling pary; odwołania: powód w event.note, opis gospodarza tylko o kraju (przeniesiono do / odebrano / rezygnacja); MŚ bandy M 2020 = DEMO (Dywizja B); notki DEMO <federacja>: zamiast Wg
-- (2026-12-23 14:30) – zmiany w bazie sports względem przyrostu 005 (000 = stan bazy przed pierwszym przyrostem).
-- Plik generuje generatory/przyrost.py. Przyrosty wykonywać PO KOLEI, bez pomijania (lista: sql/przyrosty/lista.txt).
--
-- JAK (psql / PSQL Tool w pgAdminie, baza sports):
--   1) PRÓBA – nic nie zapisuje (na końcu ROLLBACK); sprawdź, czy nie ma błędów i czy KONTROLA na końcu pokazuje same OK:
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_006.sql'
--   2) ZAPIS – to samo, ale na końcu liczniki IDENTITY (setval) i COMMIT:
--        \set zapisz
--        \i 'C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/sql/przyrosty/przyrost_006.sql'
--        \unset zapisz
-- Wszystko w jednej transakcji: błąd w dowolnym kroku = nic nie zostaje zapisane.
--
-- ZMIANY (wiersze):
--   event                nowe     0   zmienione    42   usunięte     0
--   event_country_role   nowe     2   zmienione    74   usunięte     2
--   competition          nowe     1   zmienione    54   usunięte     0
--   result               nowe     6   zmienione  2316   usunięte     2
--
-- Dane nowych i zmienionych wierszy są niżej, w blokach COPY … FROM STDIN (dosłownie linie z import/*.csv, zakończone \.).
\set ON_ERROR_STOP on
\set enc_przed :ENCODING
\encoding UTF8
BEGIN;

-- event: nowe 0, zmienione 42
CREATE TEMP TABLE s_event ON COMMIT DROP AS SELECT id, series_id, year, number, ident, cancelled, note FROM event WITH NO DATA;
COPY s_event (id, series_id, year, number, ident, cancelled, note) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
6;1;1916;6;;true;IWŚ
12;1;1940;12;;true;IIWŚ
13;1;1944;13;;true;IIWŚ
36;2;1916;;;true;IWŚ | planowane na początek lutego w Schwarzwaldzie: hokej na lodzie, narciarstwo klasyczne, łyżwiarstwo szybkie i figurowe
41;2;1940;;;true;IIWŚ
42;2;1944;;;true;IIWŚ
116;7;1936;;Olimpiada Ludowa 1936;true;wybuch wojny domowej w Hiszpanii (18 VII 1936)
118;7;1967;;GANEFO 1967;true;przyczyny polityczne (napięcia na Bliskim Wschodzie) | zamiast nich 1. Azjatyckie GANEFO 1966 w Phnom Penh | 2. Azjatyckie GANEFO 1970 (Pekin, potem Pjongjang) też się nie odbyło
127;8;2005;6;;true;koniec cyklu IDW (XII 2001)
128;8;2005;;Zimowe IDW;true;koniec cyklu IDW | planowane 2. zimowe IDW (100-lecie prowincji Alberta)
203;10;1940;;;true;IIWŚ
268;10;2020;;;true;COVID-19
347;77;2020;;;true;COVID-19
542;11;2003;;;true;epidemia SARS
555;11;2020;;;true;COVID-19
593;81;2019;;P.4 Narodów 2019;true;spór szwedzkiego związku z reprezentantkami
1116;9;2021;;;true;COVID-19
1184;36;1968;;;true;IHF odwołała MŚ po interwencji ZSRR i wojsk Układu Warszawskiego w CS
1260;37;2020;;;true;COVID-19
1282;39;2020;;;true;COVID-19
1283;39;2021;;;true;COVID-19
1286;122;2023;;;true;brak finansowania (miesiąc przed startem)
1323;25;1972;;MŚ FIEFF 1972;true;nacisk hiszpańskiej federacji piłkarskiej na organizatora | FIEFF rozwiązana w 1972?
1439;57;2020;;;true;COVID-19 | planowane etapy nieznane
1536;69;2020;;;true;COVID-19 | planowane 1–6 IX 2020 razem z Superfinałem EBSL
1657;13;2020;40;;false;FIB: tylko Dywizja B (miejsca 9+), turniej o tytuł MŚ (Dywizja A) odwołany – COVID-19
1658;13;2022;41;;true;inwazja Rosji na Ukrainę (Finlandia i Szwecja wycofały się)
1801;16;2020;;;true;COVID-19
1849;17;2020;;;true;COVID-19
1861;18;2020;;;true;COVID-19
1862;18;2021;;;true;COVID-19
1866;18;2025;;;true;nie znaleziono gospodarza
1880;19;2020;;;true;COVID-19
1951;74;2020;;;true;COVID-19
2044;59;2020;;;true;COVID-19
2045;59;2023;;;true;Francja zrezygnowała z organizacji MŚ 2025, turniej przestał być kwalifikacją
2108;76;1993;;;true;brak śniegu
2167;22;2020;25;;true;COVID-19
2275;58;2020;;;true;COVID-19 | planowane etapy nieznane
2280;124;1998;;;true;zamiast MŚ pokazowa seria 5 meczów Kanada–Finlandia w Europie (Finlandia 3:2)
2290;124;2021;;;true;COVID-19
2294;124;2023;15;;false;IRF: tylko President's Pool (miejsca 3+), turniej o tytuł MŚ przełożony na 2025
\.
-- event_country_role: nowe 2, zmienione 74
CREATE TEMP TABLE s_event_country_role ON COMMIT DROP AS SELECT event_id, country_id, role, cities, note FROM event_country_role WITH NO DATA;
COPY s_event_country_role (event_id, country_id, role, cities, note) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
72;100;CANCELLED;"{""Champaign""}";przeniesiono do WB (Stoke Mandeville) – rezygnacja Uniwersytetu Illinois III 1984 (finanse) | zawody na wózkach
1657;248;HOST;"{""Irkuck""}";
4;271;CANCELLED;"{""Rzym""}";przeniesiono do WB (Londyn) – rezygnacja 1906 po wybuchu Wezuwiusza
6;241;CANCELLED;"{""Berlin""}";
12;157;CANCELLED;"{""Tokio""}";przeniesiono do Finlandii (Helsinki) – rezygnacja 1938, wojna z Chinami
12;213;CANCELLED;"{""Helsinki""}";
13;270;CANCELLED;"{""Londyn""}";
36;241;CANCELLED;"{""Schwarzwald""}";
41;157;CANCELLED;"{""Sapporo""}";przeniesiono do Szwajcarii (St. Moritz) – rezygnacja 1938, wojna z Chinami
41;259;CANCELLED;"{""Sankt Moritz""}";przeniesiono do Niemiec (Garmisch-Partenkirchen) – rezygnacja 1939 po sporze o narciarstwo alpejskie
41;241;CANCELLED;"{""Garmisch-Partenkirchen""}";
42;271;CANCELLED;"{""Cortina d'Ampezzo""}";
50;100;CANCELLED;"{""Denver""}";przeniesiono do Austrii (Innsbruck) – rezygnacja 1972 po referendum w Kolorado
88;95;CANCELLED;"{""Calgary""}";przeniesiono do Austrii (Innsbruck) – rezygnacja: trudności finansowe i rekrutacyjne
105;55;CANCELLED;"{""Port Elizabeth""}";przeniesiono do Finlandii (Lahti) – rezygnacja VIII 1994: sytuacja polityczna w kraju
116;222;CANCELLED;"{""Barcelona""}";
118;26;CANCELLED;"{""Kair""}";
127;100;CANCELLED;"{""Phoenix""}";
128;95;CANCELLED;"{""Calgary""}";
130;223;CANCELLED;"{""Amsterdam"",""Haga"",""Eindhoven""}";przeniesiono do Białorusi (Mińsk) – rezygnacja VI 2015: brak gwarancji finansowych (57,5 mln euro), słabe zainteresowanie federacji | kandydatura ogólnokrajowa, zatwierdzona przez EOC V 2015
135;214;HOST;"{""Paryż"",""Antibes"",""Bordeaux"",""Hawr"",""Lille"",""Marsylia"",""Reims"",""Strasburg"",""Tuluza""}";Colombes – miasto w aglomeracji Paryża | mecz w Lyonie odwołany (wycofanie Austrii)
145;86;CANCELLED;"{""Bogota"",""Medellín"",""Cali"",""Bucaramanga"",""Barranquilla"",""Pereira""}";przeniesiono do Meksyku – rezygnacja 1982 (koszty) | miasta planowane i/lub niepotwierdzone wg wszystkich źródeł: Pereira?, Barranquilla
154;162;HOST;"{""Doha"",""Al-Chaur""}";Lusajl, Ar-Rajjan, Al-Wakra – miasta w aglomeracji Dohy | rozegrane XI–XII 2022
155;100;HOST;"{""Nowy Jork"",""Boston"",""Filadelfia"",""Los Angeles"",""Zatoka San Francisco"",""Seattle"",""Atlanta"",""Dallas"",""Houston"",""Kansas City"",""Miami""}";San Francisco – miasto w aglomeracji Zatoki San Francisco | finał w East Rutherford (New Jersey)
162;283;CANCELLED;{};przeniesiono do Australii – odebrano 2002 po sporze o reklamy na stadionach | brak danych o miastach
181;270;CANCELLED;"{""Londyn""}";przeniesiono do Finlandii (Helsinki) – rząd zrezygnował ze stadionu Picketts Lock (koszty)
203;241;CANCELLED;"{""Garmisch-Partenkirchen""}";
268;259;CANCELLED;"{""Zurych"",""Lozanna""}";
269;202;CANCELLED;"{""Mińsk""}";odebrano I 2021 – protesty po wyborach na Białorusi
271;248;CANCELLED;"{""Sankt Petersburg""}";przeniesiono do Finlandii i Łotwy – odebrano IV 2022 po agresji Rosji na Ukrainę
318;222;MOVED;"{""Bilbao""}";przeniesiono do Sewilli – brak gwarancji kibiców (COVID-19)
318;200;CANCELLED;"{""Bruksela""}";przeniesiono do Anglii (Londyn) – odebrano 2017, brak nowego stadionu
318;224;CANCELLED;"{""Dublin""}";przeniesiono do Rosji i Anglii (Sankt Petersburg, Londyn) – brak gwarancji kibiców (COVID-19)
320;225;CANCELLED;"{""Belfast""}";odebrano 2024 – Casement Park nie zostanie przebudowany na czas (koszty)
347;214;CANCELLED;"{""Paryż""}";
499;214;HOST;"{""Lille""}";Roubaix – miasto w aglomeracji Lille | w ramach wystawy Nord 1911, nieoficjalne ME UIAFA (związek konkurencyjny wobec FIFA)
542;145;CANCELLED;"{""Pekin""}";
555;95;CANCELLED;"{""Halifax"",""Truro""}";
593;260;CANCELLED;"{""Luleå""}";
985;271;CANCELLED;"{""Florencja""}";przeniesiono do Niemiec (Brema) – stadion niegotowy
1088;199;CANCELLED;{};przeniesiono do Niemiec – Anschluss (III 1938) | brak danych o miastach
1116;196;CANCELLED;"{""Andora""}";
1184;273;CANCELLED;"{""(miasta nieznane – do sprawdzenia)""}";
1190;223;HOST;"{""Rotterdam"",""Almere"",""Amsterdam"",""Apeldoorn"",""Arnhem"",""Breda"",""Delft"",""Enschede"",""Groningen"",""Haga"",""Heerlen"",""Hoorn"",""Leeuwarden"",""Sittard"",""Utrecht"",""Veenendaal"",""Weert""}";Schiedam – miasto w aglomeracji Rotterdamu | pozostałe miasta nieznane
1193;199;HOST;"{""Wiedeń"",""Krems an der Donau"",""Sankt Pölten"",""Wiener Neustadt""}";Stockerau – miasto w aglomeracji Wiednia | pozostałe miasta nieznane
1245;243;CANCELLED;"{""Oslo"",""Stavanger"",""Trondheim""}";rezygnacja ze współorganizacji – COVID-19
1260;271;CANCELLED;"{""Pescara""}";
1282;260;CANCELLED;"{""(miasta nieznane – do sprawdzenia)""}";
1283;222;CANCELLED;"{""(miasta nieznane – do sprawdzenia)""}";
1285;100;CANCELLED;"{""San Diego""}";przeniesiono do Kataru (Doha) – rezygnacja organizatora, brak sponsorów
1286;153;CANCELLED;"{""Bali""}";
1323;222;CANCELLED;"{""(miasta nieznane – do sprawdzenia)""}";
1390;274;CANCELLED;"{""Brisbane""}";odebrano – sankcje Australii wobec Fidżi po zamachu stanu 2000 (odmowa wiz)
1391;194;CANCELLED;"{""Dubaj""}";wyłączony z cyklu – wycofanie drużyn po 11 IX 2001
1392;181;CANCELLED;"{""Singapur""}";epidemia SARS
1392;145;CANCELLED;"{""Pekin""}";epidemia SARS
1392;173;CANCELLED;"{""Kuala Lumpur""}";powód nieznany
1392;80;CANCELLED;"{""Santiago""}";wycofanie głównego sponsora
1402;77;CANCELLED;"{""La Plata""}";rezygnacja – problemy logistyczne
1403;96;MINE;"{""Atlanta""}";Kennesaw – miasto w aglomeracji Atlanty | Georgia
1404;96;MINE;"{""Atlanta""}";Kennesaw – miasto w aglomeracji Atlanty | Georgia
1405;96;MINE;"{""Atlanta""}";Kennesaw – miasto w aglomeracji Atlanty | Georgia
1409;151;CANCELLED;"{""Hongkong""}";COVID-19
1409;181;CANCELLED;"{""Singapur""}";COVID-19
1409;197;CANCELLED;"{""Londyn""}";COVID-19
1409;214;CANCELLED;"{""Paryż""}";COVID-19
1409;95;CANCELLED;"{""Victoria""}";Langford – miasto w aglomeracji Victorii | COVID-19
1481;86;CANCELLED;{};przeniesiono do Brazylii (Caxias do Sul) – rezygnacja | brak danych o miastach
1536;246;CANCELLED;"{""Nazaré""}";
1556;244;MINE;"{""Rostock""}";Warnemünde – dzielnica Rostocku | teren byłej NRD
1557;244;MINE;"{""Rostock""}";Warnemünde – dzielnica Rostocku | teren byłej NRD
1979;197;HOST;"{""Londyn"",""Newcastle"",""Huddersfield"",""Hull"",""Keighley"",""Leeds"",""Manchester"",""St Helens"",""Warrington"",""Wigan""}";Gateshead – miasto w aglomeracji Newcastle | finał na Wembley
1980;197;HOST;"{""Manchester"",""Barrow-in-Furness"",""Bolton"",""Castleford"",""Newcastle"",""Gloucester"",""Huddersfield"",""Hull"",""Leeds"",""Londyn"",""Reading"",""St Helens"",""Watford"",""Widnes"",""Workington""}";Gateshead – miasto w aglomeracji Newcastle | finał na Old Trafford
1982;197;HOST;"{""Manchester"",""Bristol"",""Halifax"",""Huddersfield"",""Hull"",""Leeds"",""Leigh"",""Londyn"",""Rochdale"",""St Helens"",""Warrington"",""Wigan"",""Workington""}";Salford – miasto w aglomeracji Manchesteru | finał na Old Trafford
1996;214;COHOST;"{""Paryż""}";Nanterre – miasto w aglomeracji Paryża | mecz otwarcia
2276;95;HOST;"{""Ottawa""}";Gloucester – dzielnica Ottawy | wtedy osobne miasto (do 2001)
\.
-- competition: nowe 1, zmienione 54
CREATE TEMP TABLE s_competition ON COMMIT DROP AS SELECT id, event_id, discipline_event_id, gender, kind, note FROM competition WITH NO DATA;
COPY s_competition (id, event_id, discipline_event_id, gender, kind, note) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
3864;1657;293;M;DEMO;FIB: tylko Dywizja B (miejsca 9+), turniej o tytuł MŚ (Dywizja A) odwołany – COVID-19
17;3;87;M;DEMO;MKOl: oficjalnie | 4 mile, startowały 2 kluby z USA, liczono wszystkich 5 zawodników
18;3;134;M;DEMO;MKOl: oficjalnie, drużyny klubowe (Kanada, USA) | startowały tylko 3 drużyny
19;3;166;M;DEMO;MKOl: oficjalnie | kluby z USA
78;15;140;M;DEMO;MKOl: pokazowo, jeden mecz
233;38;335;M;DEMO;MKOl: pokazowo
240;40;335;M;DEMO;MKOl: pokazowo
243;43;335;M;DEMO;MKOl: pokazowo
245;44;293;M;DEMO;MKOl: pokazowo | startowały tylko 3 drużyny
271;53;301;M;DEMO;MKOl: pokazowo
272;53;301;W;DEMO;MKOl: pokazowo
277;54;301;M;DEMO;MKOl: pokazowo
278;54;301;W;DEMO;MKOl: pokazowo
697;283;83;M;DEMO;IAAF: pokazowo | konkurencja pozamistrzowska – medale poza klasyfikacją medalową
698;283;83;W;DEMO;IAAF: pokazowo | konkurencja pozamistrzowska – medale poza klasyfikacją medalową | startowały tylko 3 drużyny
1179;515;134;W;DEMO;FIFA: turniej próbny przed pierwszymi MŚ kobiet (1991)
1266;612;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1267;613;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1268;614;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1270;616;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1271;617;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1272;618;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1274;620;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1275;621;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1276;622;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1278;624;170;W;DEMO;FIRA-AER: bez tytułu mistrzyń Europy
1279;625;170;W;DEMO;Rugby Europe: bez tytułu mistrzyń Europy
1280;626;170;W;DEMO;Rugby Europe: bez tytułu mistrzyń Europy
1281;627;170;W;DEMO;Rugby Europe: bez tytułu mistrzyń Europy
1295;639;170;M;DEMO;FIRA: Trophée européen (fr.wikipedia liczy jako tytuł ME, de.wikipedia jako kwalifikacje do MŚ)
1296;640;170;M;DEMO;FIRA: Trophée européen (fr.wikipedia liczy jako tytuł ME, de.wikipedia jako kwalifikacje do MŚ)
1351;695;311;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR (przed EHT)
1352;696;311;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR (przed EHT)
1353;697;311;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR (przed EHT)
1354;698;311;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR (przed EHT)
2439;1451;133;M;DEMO;UEFA: turniej eksperymentalny (ME od 1999)
2574;1587;136;W;DEMO;AMF: turniej pilotażowy (MŚ kobiet od 2008)
2613;1617;293;M;DEMO;Organizator: turniej towarzyski 4 państw, przed założeniem IBF (1955)
2680;1686;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2681;1687;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2682;1688;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2683;1689;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2684;1690;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2685;1691;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2686;1692;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2687;1693;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2688;1694;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2689;1695;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
2690;1696;293;M;DEMO;Organizator: turniej towarzyski, po rozpadzie ZSRR, także drugie składy i drużyny regionów
3125;2046;168;W;DEMO;ERL: turniej Euro B
3145;2053;224;M;DEMO;UIPMB: sztafeta nieoficjalna
3505;2142;2;X;DEMO;UIPMB: nieoficjalne MŚ
3842;2268;335;M;DEMO;FIS: anulowane w 1946
3846;2276;336;W;DEMO;IRF: oficjalnie, ale 6 z 8 drużyn to drużyny regionalne Kanady
3862;2294;336;W;DEMO;IRF: tylko President's Pool (miejsca 3+), turniej o tytuł MŚ przełożony na 2025 | startowały tylko 3 drużyny
\.
-- result: nowe 6, zmienione 2316
CREATE TEMP TABLE s_result ON COMMIT DROP AS SELECT id, competition_id, country_id, team_suffix, club_or_team, stage, place, status, score, note FROM result WITH NO DATA;
COPY s_result (id, competition_id, country_id, team_suffix, club_or_team, stage, place, status, score, note) FROM STDIN WITH (FORMAT csv, DELIMITER ';');
15372;388;2;;Smyrna;PLACEMENT;2;OK;12:0;GBR ×7?, FRA ×3?, ARM ×1? | po DSQ Aten mecz był o 2.m
15373;388;220;(2);Omilos Filomouson Saloniki;PLACEMENT;3;OK;0:12;klub z Salonik (wtedy Imperium Osmańskie) | po DSQ Aten mecz był o 2.m
15374;3864;269;;;FINAL;1;OK;4:1;
15375;3864;263;;;FINAL;2;OK;1:4;
15376;3864;256;;;PLACEMENT;3;OK;3:2;
15377;3864;175;;;PLACEMENT;4;OK;2:3;
5;2;211;;;;;EXH;9:0 lub 15:0;
6;2;220;;Podilatikos Syllogos Athinon;;;EXH;0:9 lub 0:15;
11;4;214;;La Citoyenne (Nouzon);FINAL;1;OK;;klasyfikacja ogólna (10 konkursów) | startowały tylko towarzystwa francuskie | dalsze miejsca nieustalone
15;5;214;;Joseph Lecornu;FINAL;1;OK;;duże latawce (były też konkursy małych i średnich) | startowali tylko 2 zawodnicy
19;7;214;;Georges Teste;FINAL;1;OK;;Paryż – Tuluza – Paryż | startowali tylko Francuzi
47;15;214;;Élie Lesueur;FINAL;1;OK;;Concours d’honneur na Sekwanie (Île des Cygnes) | startowali tylko Francuzi
82;26;270;;;FINAL;1;OK;2:0;skład angielski (FA)
83;26;211;;;FINAL;2;OK;0:2;
84;26;223;;;PLACEMENT;3;OK;2:0;
85;26;260;;;PLACEMENT;4;OK;0:2;
88;27;270;(2);Metropolitan Police K Division;FINAL;3;OK;w.o.;
100;30;213;;;SEMIFINAL;4;OK;12 pkt (półfinał);odpadła w półfinale | miejsce dzielone
101;30;241;;;SEMIFINAL;4;OK;12 pkt (półfinał);odpadła w półfinale | miejsce dzielone
108;33;270;;;FINAL;1;OK;4:2;skład angielski (FA)
109;33;211;;;FINAL;2;OK;2:4;
110;33;223;;;PLACEMENT;3;OK;9:0;
111;33;213;;;PLACEMENT;4;OK;0:9;
130;39;200;;;FINAL;1;OK;2:0 prz.;
131;39;222;;;PLACEMENT;2;OK;3:1;po DSQ CS mecz był o 2.m
132;39;208;;;FINAL;2;DSQ;0:2 prz.;zeszła z boiska w finale w 39. min, wykluczona – miejsce z boiska
133;39;223;;;PLACEMENT;3;OK;1:3;po DSQ CS mecz był o 2.m
134;39;271;;;PLACEMENT;4;OK;3:1;4. wg FIFA: w turnieju o 2. miejsce (po DSQ CS) 2–1 pd. z Norwegią, 0–2 z Hiszpanią
162;47;90;;;FINAL;1;OK;3:0;
163;47;259;;;FINAL;2;OK;0:3;
164;47;260;;;PLACEMENT;3;OK;1:1 powt. 3:1;
165;47;223;;;PLACEMENT;4;OK;1:1 powt. 1:3;
185;53;90;;;FINAL;1;OK;1:1 powt. 2:1;
186;53;77;;;FINAL;2;OK;1:1 powt. 1:2;
187;53;271;;;PLACEMENT;3;OK;11:3;
188;53;26;;;PLACEMENT;4;OK;3:11;
222;63;271;;;FINAL;1;OK;2:1 pd.;
223;63;199;;;FINAL;2;OK;1:2 pd.;
224;63;243;;;PLACEMENT;3;OK;3:2;
225;63;245;;;PLACEMENT;4;OK;2:3;
226;63;88;;;QUARTERFINAL;4;ANN;w.o. (4:2 pd.);przegrało w.o. – nie stawiło się na powtórkę ćwierćfinału z Austrią, nakazaną po proteście Austrii
232;66;1;;;FINAL;1;OK;;rajd gwiaździsty do Berlina | zwycięzcy niepewni: Betty Haig (Wielka Brytania) wg en.wiki, Huschke von Hanstein (Niemcy) wg de.wiki
252;72;260;;;FINAL;1;OK;3:1;
253;72;228;;;FINAL;2;OK;1:3;
254;72;211;;;PLACEMENT;3;OK;5:3;
255;72;270;;;PLACEMENT;4;OK;3:5;
272;77;269;;;FINAL;1;OK;2:0;
273;77;228;;;FINAL;2;OK;0:2;
274;77;260;;;PLACEMENT;3;OK;2:0;
275;77;247;;Niemcy;PLACEMENT;4;OK;0:2;
277;78;211;;;FINAL;2;OK;11:19;
294;83;273;;;FINAL;1;OK;1:0;
295;83;228;;;FINAL;2;OK;0:1;
296;83;205;;;PLACEMENT;3;OK;3:0;
297;83;152;;;PLACEMENT;4;OK;0:3;
315;88;228;;;FINAL;1;OK;3:1;
316;88;211;;;FINAL;2;OK;1:3;
317;88;269;;;PLACEMENT;3;OK;2:1;
318;88;271;;;PLACEMENT;4;OK;1:2;
335;93;269;;;FINAL;1;OK;2:1;
336;93;208;;;FINAL;2;OK;1:2;
337;93;244;;wspólna reprezentacja Niemiec (EUA);PLACEMENT;3;OK;3:1;
338;93;26;;ZRA;PLACEMENT;4;OK;1:3;
355;98;269;;;FINAL;1;OK;4:1;
356;98;205;;;FINAL;2;OK;1:4;
357;98;157;;;PLACEMENT;3;OK;2:0;
358;98;97;;;PLACEMENT;4;OK;0:2;
379;104;245;;;FINAL;1;OK;2:1;
380;104;269;;;FINAL;2;OK;1:2;
381;104;244;;;PLACEMENT;3;OK;2:2;
384;105;208;;;FINAL;2;OK;16:21;
386;105;244;;;PLACEMENT;4;OK;16:19;
407;111;244;;;FINAL;1;OK;3:1;
408;111;245;;;FINAL;2;OK;1:3;
409;111;273;;;PLACEMENT;3;OK;2:0;
410;111;79;;;PLACEMENT;4;OK;0:2;
412;112;250;;;FINAL;2;OK;15:19;
414;112;247;;;PLACEMENT;4;OK;18:21;
439;119;208;;;FINAL;1;OK;1:0;
440;119;244;;;FINAL;2;OK;0:1;
441;119;273;;;PLACEMENT;3;OK;2:0;
442;119;228;;;PLACEMENT;4;OK;0:2;
444;120;273;;;FINAL;2;OK;22:23 pd.;
446;120;269;;;PLACEMENT;4;OK;18:20;
471;127;214;;;FINAL;1;OK;2:0;
472;127;79;;;FINAL;2;OK;0:2;
473;127;228;;;PLACEMENT;3;OK;2:1;
474;127;271;;;PLACEMENT;4;OK;1:2;
476;128;247;;;FINAL;2;OK;17:18;
478;128;211;;;PLACEMENT;4;OK;19:23;
503;135;273;;;FINAL;1;OK;2:1 pd.;
504;135;79;;;FINAL;2;OK;1:2 pd.;
505;135;247;;;PLACEMENT;3;OK;3:0;
506;135;271;;;PLACEMENT;4;OK;0:3;
508;136;165;;;FINAL;2;OK;25:32;
510;136;269;;;PLACEMENT;4;OK;23:27;
535;143;222;;;FINAL;1;OK;3:2;
536;143;245;;;FINAL;2;OK;2:3;
537;143;31;;;PLACEMENT;3;OK;1:0;
538;143;274;;;PLACEMENT;4;OK;0:1;
540;144;260;;;FINAL;2;OK;20:22;
542;144;226;;;PLACEMENT;4;OK;20:24;
544;145;243;;;FINAL;2;OK;21:28;
546;145;241;;;PLACEMENT;4;OK;20:24;
567;151;51;;;FINAL;1;OK;3:2;
568;151;77;;;FINAL;2;OK;2:3;
569;151;79;;;PLACEMENT;3;OK;5:0;
570;151;246;;;PLACEMENT;4;OK;0:5;
576;153;260;;;FINAL;2;OK;26:27;
578;153;214;;;PLACEMENT;4;OK;25:27;
580;154;165;;;FINAL;2;OK;33:37 pd.;
582;154;243;;;PLACEMENT;4;OK;18:20;
604;160;35;;;FINAL;1;OK;2:2 k. 5:3;
605;160;222;;;FINAL;2;OK;2:2 k. 3:5;
606;160;80;;;PLACEMENT;3;OK;2:0;
607;160;100;;;PLACEMENT;4;OK;0:2;
613;162;260;;;FINAL;2;OK;26:28;
615;162;255;;;PLACEMENT;4;OK;22:26;
617;163;269;;;FINAL;2;OK;27:31;
619;163;165;;;PLACEMENT;4;OK;21:22;
640;169;77;;;FINAL;1;OK;1:0;
641;169;87;;;FINAL;2;OK;0:1;
642;169;271;;;PLACEMENT;3;OK;1:0;
643;169;154;;;PLACEMENT;4;OK;0:1;
649;171;241;;;FINAL;2;OK;24:26;
651;171;269;;;PLACEMENT;4;OK;26:28;
652;172;211;;;FINAL;1;OK;34:34 pd. k. 4:2;
653;172;165;;;FINAL;2;OK;34:34 pd. k. 2:4;
655;172;214;;;PLACEMENT;4;OK;18:21;
681;178;77;;;FINAL;1;OK;1:0;
682;178;51;;;FINAL;2;OK;0:1;
683;178;79;;;PLACEMENT;3;OK;3:0;
684;178;200;;;PLACEMENT;4;OK;0:3;
690;180;226;;;FINAL;2;OK;23:28;
692;180;206;;;PLACEMENT;4;OK;29:35;
694;181;248;;;FINAL;2;OK;27:34;
696;181;269;;;PLACEMENT;4;OK;28:33;
720;187;97;;;FINAL;1;OK;2:1;
721;187;79;;;FINAL;2;OK;1:2;
722;187;165;;;PLACEMENT;3;OK;2:0;
723;187;157;;;PLACEMENT;4;OK;0:2;
729;189;260;;;FINAL;2;OK;21:22;
731;189;269;;;PLACEMENT;4;OK;26:33;
733;190;207;;;FINAL;2;OK;23:26;
735;190;165;;;PLACEMENT;4;OK;29:31;
757;196;79;;;FINAL;1;OK;1:1 k. 5:4;
758;196;241;;;FINAL;2;OK;1:1 k. 4:5;
759;196;51;;;PLACEMENT;3;OK;3:2;
760;196;114;;;PLACEMENT;4;OK;2:3;
766;198;214;;;FINAL;2;OK;26:28;
768;198;245;;;PLACEMENT;4;OK;25:31;
770;199;214;;;FINAL;2;OK;19:22;
772;199;223;;;PLACEMENT;4;OK;26:36;
774;200;270;;;FINAL;2;OK;7:43;
776;200;157;;;PLACEMENT;4;OK;14:54;
778;201;283;;;FINAL;2;OK;17:24;
780;201;270;;;PLACEMENT;4;OK;10:33;
806;208;79;;;FINAL;1;OK;2:1 pd.;
807;208;222;;;FINAL;2;OK;1:2 pd.;
808;208;97;;;PLACEMENT;3;OK;3:1;
809;208;157;;;PLACEMENT;4;OK;1:3;
815;210;211;;;FINAL;2;OK;23:25;
817;210;26;;;PLACEMENT;4;OK;31:33;
819;211;248;;;FINAL;2;OK;25:30;
821;211;260;;;PLACEMENT;4;OK;19:36;
823;212;283;;;FINAL;2;OK;12:27;
825;212;270;;;PLACEMENT;4;OK;12:17;
827;213;214;;;FINAL;2;OK;12:26;
829;213;270;;;PLACEMENT;4;OK;12:21;
854;220;222;;;FINAL;1;OK;5:3 pd.;
855;220;214;;;FINAL;2;OK;3:5 pd.;
856;220;45;;;PLACEMENT;3;OK;6:0;
857;220;26;;;PLACEMENT;4;OK;0:6;
863;222;241;;;FINAL;2;OK;26:39;
865;222;257;;;PLACEMENT;4;OK;22:23;
867;223;214;;;FINAL;2;OK;21:29;
869;223;260;;;PLACEMENT;4;OK;25:30;
871;224;275;;;FINAL;2;OK;7:28;
873;224;274;;;PLACEMENT;4;OK;19:26;
875;225;95;;;FINAL;2;OK;12:19;
877;225;274;;;PLACEMENT;4;OK;12:14;
1053;271;243;;;FINAL;1;OK;10:2;
1054;271;259;;;FINAL;2;OK;2:10;
1055;271;95;;;SEMIFINAL;3;OK;8:5;
1056;271;100;;;;4;OK;5:8;
1057;272;95;;;FINAL;1;OK;7:5;
1058;272;260;;;FINAL;2;OK;5:7;
1059;272;243;;;SEMIFINAL;3;OK;6:5;
1060;272;247;;;;4;OK;5:6;
1077;277;259;;;FINAL;1;OK;7:6 pd.;
1078;277;243;;;FINAL;2;OK;6:7 pd.;
1079;277;100;;;PLACEMENT;3;OK;9:2;
1080;277;95;;;PLACEMENT;4;OK;2:9;
1081;278;241;;;FINAL;1;OK;9:2;
1082;278;243;;;FINAL;2;OK;2:9;
1083;278;95;;;PLACEMENT;3;OK;9:3;
1084;278;211;;;PLACEMENT;4;OK;3:9;
1117;287;259;;;FINAL;1;OK;9:3;
1118;287;95;;;FINAL;2;OK;3:9;
1119;287;243;;;PLACEMENT;3;OK;9:4;
1120;287;100;;;PLACEMENT;4;OK;4:9;
1121;288;95;;;FINAL;1;OK;7:5;
1122;288;211;;;FINAL;2;OK;5:7;
1123;288;260;;;PLACEMENT;3;OK;10:6;
1124;288;258;;;PLACEMENT;4;OK;6:10;jako Wielka Brytania
1145;294;243;;;FINAL;1;OK;6:5;
1146;294;95;;;FINAL;2;OK;5:6;
1147;294;259;;;PLACEMENT;3;OK;7:3;
1148;294;260;;;PLACEMENT;4;OK;3:7;
1149;295;258;;;FINAL;1;OK;4:3;jako Wielka Brytania
1150;295;259;;;FINAL;2;OK;3:4;
1151;295;95;;;PLACEMENT;3;OK;9:5;
1152;295;100;;;PLACEMENT;4;OK;5:9;
1173;301;95;;;FINAL;1;OK;10:4;
1174;301;213;;;FINAL;2;OK;4:10;
1175;301;100;;;PLACEMENT;3;OK;8:6;
1176;301;258;;;PLACEMENT;4;OK;6:8;jako Wielka Brytania
1177;302;260;;;FINAL;1;OK;7:6 pd.;
1178;302;259;;;FINAL;2;OK;6:7 pd.;
1179;302;95;;;PLACEMENT;3;OK;11:5;
1180;302;243;;;PLACEMENT;4;OK;5:11;
1201;308;95;;;FINAL;1;OK;6:3;
1202;308;243;;;FINAL;2;OK;3:6;
1203;308;259;;;PLACEMENT;3;OK;5:4;
1204;308;260;;;PLACEMENT;4;OK;4:5;
1205;309;260;;;FINAL;1;OK;7:6 pd.;
1206;309;95;;;FINAL;2;OK;6:7 pd.;
1207;309;145;;;PLACEMENT;3;OK;12:6;
1208;309;259;;;PLACEMENT;4;OK;6:12;
1233;316;95;;;FINAL;1;OK;9:3;
1234;316;258;;;FINAL;2;OK;3:9;jako Wielka Brytania
1235;316;260;;;PLACEMENT;3;OK;6:4 pd.;
1236;316;145;;;PLACEMENT;4;OK;4:6 pd.;
1237;317;95;;;FINAL;1;OK;6:3;
1238;317;260;;;FINAL;2;OK;3:6;
1239;317;258;;;PLACEMENT;3;OK;6:5;jako Wielka Brytania
1240;317;259;;;PLACEMENT;4;OK;5:6;
1265;324;100;;;FINAL;1;OK;10:7;
1266;324;260;;;FINAL;2;OK;7:10;
1267;324;259;;;PLACEMENT;3;OK;7:5;
1268;324;95;;;PLACEMENT;4;OK;5:7;
1269;325;260;;;FINAL;1;OK;8:3;
1270;325;165;;;FINAL;2;OK;3:8;
1271;325;157;;;PLACEMENT;3;OK;5:3;
1272;325;258;;;PLACEMENT;4;OK;3:5;jako Wielka Brytania
1273;326;95;;;FINAL;1;OK;10:3;
1274;326;259;;;FINAL;2;OK;3:10;
1275;326;243;;;PLACEMENT;3;OK;4:8;brąz po DSQ (za doping) pary OAR/Rosji
1276;326;248;;;PLACEMENT;3;DSQ;8:4;jako Olimpijscy Sportowcy z Rosji (OAR) | brąz odebrany po DSQ (za doping)
1302;333;260;;;FINAL;1;OK;5:4 pd.;
1303;333;258;;;FINAL;2;OK;4:5 pd.;jako Wielka Brytania
1304;333;95;;;PLACEMENT;3;OK;8:5;
1305;333;100;;;PLACEMENT;4;OK;5:8;
1306;334;258;;;FINAL;1;OK;10:3;jako Wielka Brytania
1307;334;157;;;FINAL;2;OK;3:10;
1308;334;260;;;PLACEMENT;3;OK;9:7;
1309;334;259;;;PLACEMENT;4;OK;7:9;
1310;335;271;;;FINAL;1;OK;8:5;
1311;335;243;;;FINAL;2;OK;5:8;
1312;335;260;;;PLACEMENT;3;OK;9:3;
1313;335;258;;;PLACEMENT;4;OK;3:9;jako Wielka Brytania
1338;342;95;;;FINAL;1;OK;9:6;
1339;342;258;;;FINAL;2;OK;6:9;jako Wielka Brytania
1340;342;259;;;PLACEMENT;3;OK;9:1;
1341;342;243;;;PLACEMENT;4;OK;1:9;
1342;343;260;;;FINAL;1;OK;6:5;
1343;343;259;;;FINAL;2;OK;5:6;
1344;343;95;;;PLACEMENT;3;OK;10:7;
1345;343;100;;;PLACEMENT;4;OK;7:10;
1346;344;260;;;FINAL;1;OK;6:5;
1347;344;100;;;FINAL;2;OK;5:6;
1348;344;271;;;PLACEMENT;3;OK;5:3;
1349;344;258;;;PLACEMENT;4;OK;3:5;jako Wielka Brytania
1358;347;95;;;FINAL;1;OK;7:4;
1359;347;258;;;FINAL;2;OK;4:7;jako Wielka Brytania
1360;347;260;;;PLACEMENT;3;OK;10:2;
1361;347;243;;;PLACEMENT;4;OK;2:10;
1362;348;95;;;FINAL;1;OK;8:7;
1363;348;165;;;FINAL;2;OK;7:8;
1364;348;260;;;PLACEMENT;3;OK;7:5;
1365;348;100;;;PLACEMENT;4;OK;5:7;
1366;349;95;;;FINAL;1;OK;8:3;
1367;349;248;;;FINAL;2;OK;3:8;
1368;349;258;;;PLACEMENT;3;OK;7:3;jako Wielka Brytania
1369;349;145;;;PLACEMENT;4;OK;3:7;
1370;350;145;;;FINAL;1;OK;6:5;
1371;350;243;;;FINAL;2;OK;5:6;
1372;350;95;;;PLACEMENT;3;OK;5:3;
1373;350;165;;;PLACEMENT;4;OK;3:5;
1374;351;145;;;FINAL;1;OK;8:3;
1375;351;260;;;FINAL;2;OK;3:8;
1376;351;95;;;PLACEMENT;3;OK;8:3;
1377;351;256;;;PLACEMENT;4;OK;3:8;
1378;352;95;;;FINAL;1;OK;4:3;
1379;352;145;;;FINAL;2;OK;3:4;
1380;352;260;;;PLACEMENT;3;OK;7:4;
1381;352;165;;;PLACEMENT;4;OK;4:7;
1382;353;145;;;FINAL;1;OK;9:7;
1383;353;165;;;FINAL;2;OK;7:9;
1384;353;235;;;PLACEMENT;3;OK;11:10;
1385;353;100;;;PLACEMENT;4;OK;10:11;
1415;361;222;;;FINAL;2;OK;1:2;
1417;361;155;;;PLACEMENT;4;OK;1:2;
1419;362;241;;;FINAL;2;OK;1:2;
1421;362;157;;;PLACEMENT;4;OK;0:2;
1423;363;274;;;FINAL;2;OK;19:35;
1425;363;214;;;PLACEMENT;4;OK;10:19;
1431;365;222;;;FINAL;2;OK;0:2;
1433;365;241;;;PLACEMENT;4;OK;1:2;
1435;366;269;;;FINAL;2;OK;0:2;
1437;366;206;;;PLACEMENT;4;OK;0:2;
1439;367;55;;;FINAL;2;OK;26:31;
1441;367;270;;;PLACEMENT;4;OK;10:22;
1447;369;269;;;FINAL;2;OK;0:2;
1449;369;177;;;PLACEMENT;4;OK;0:2;
1451;370;206;;;FINAL;2;OK;1:2;
1453;370;236;;;PLACEMENT;4;OK;0:2;
1455;371;246;;;FINAL;2;OK;10:43;
1457;371;77;;;PLACEMENT;4;OK;0:17;
1467;374;248;;;FINAL;2;OK;0:2;
1469;374;162;;;PLACEMENT;4;OK;1:2;
1471;375;269;;;FINAL;2;OK;1:2;
1473;375;186;;;PLACEMENT;4;OK;0:2;
1475;376;77;;;FINAL;2;OK;24:33;
1477;376;214;;;PLACEMENT;4;OK;21:33;
1487;379;206;;;FINAL;2;OK;1:2;
1489;379;269;;;PLACEMENT;4;OK;1:2;
1491;380;77;;;FINAL;2;OK;0:2;
1493;380;243;;;PLACEMENT;4;OK;1:2;
1499;382;162;;;FINAL;2;OK;1:2;
1501;382;100;;;PLACEMENT;4;OK;0:2;
1503;383;243;;;FINAL;2;OK;0:2;
1505;383;100;;;PLACEMENT;4;OK;0:2;
1511;385;246;;;FINAL;2;OK;1:2;
1513;385;222;;;PLACEMENT;4;OK;0:2;
1515;386;241;;;FINAL;2;OK;1:2;
1517;386;211;;;PLACEMENT;4;OK;0:2;
1522;388;211;;Kopenhaga XI;FINAL;1;OK;9:0 prz.;reprezentacja Związku Piłki Nożnej Kopenhagi, nie kadra narodowa | Ateny nie wyszły na 2. połowę finału
1524;388;220;;Ethnikos GS Ateny;FINAL;2;DSQ;0:9 prz.;nie wyszli na 2. połowę finału, potem odmówili meczu o 2. miejsce i zostali wykluczeni
1526;389;241;;;FINAL;1;OK;2:0;
1527;389;220;;Omas Helliniki Peiraikos Syndesmos;FINAL;2;OK;0:2;drużyna klubowa z Pireusu
1528;389;260;;;PLACEMENT;3;OK;2:0;
1529;389;199;;;PLACEMENT;4;OK;0:2;
1543;393;214;;;FINAL;1;OK;;konkurencja specjalna armii okupacyjnych | poza punktacją
1555;396;208;;;FINAL;1;OK;3:2;bez meczu o 3. miejsce
1556;396;214;;;FINAL;2;OK;2:3;
1588;403;26;;ZRA / UAR;FINAL;1;OK;1:1 pd. los.+;
1589;403;166;;;FINAL;2;OK;1:1 pd. los.-;
1590;403;90;;reprezentacja uniwersytecka;PLACEMENT;3;OK;2:2 los.+;
1591;403;192;;;PLACEMENT;4;OK;2:2 los.-;
1592;403;77;;reprezentacja uniwersytecka;QUARTERFINAL;5;OK;1:6;miejsce dzielone przegranych ćwierćfinałów
1593;403;137;;;QUARTERFINAL;5;OK;0:7;miejsce dzielone
1594;403;145;;;QUARTERFINAL;5;OK;1:2;miejsce dzielone
1595;403;153;;;QUARTERFINAL;5;OK;1:5;miejsce dzielone
1641;414;244;;;FINAL;1;OK;18:17;
1642;414;273;;;FINAL;2;OK;17:18;
1643;414;245;;;PLACEMENT;3;OK;22:21 pd.;
1644;414;269;;;PLACEMENT;4;OK;21:22 pd.;
1645;414;205;;;PLACEMENT;5;OK;25:22;
1647;414;208;;;PLACEMENT;6;OK;32:20;na boisku 7., oficjalnie 6.
1672;421;273;(2);RFSRR;FINAL_GROUP;2;HC;3-1-1 118:115;druga drużyna gospodarza (rezerwa ZSRR) | na boisku 2., poza oficjalną klasyfikacją
1705;428;273;;;FINAL;1;OK;29:27;
1706;428;228;;;FINAL;2;OK;27:29;
1707;428;222;;;PLACEMENT;3;OK;24:19;
1708;428;100;;;PLACEMENT;4;OK;19:24;
1709;428;226;;;PLACEMENT;5;OK;24:23;
1711;428;157;;;PLACEMENT;7;OK;26:19;
1713;429;273;;;FINAL;1;OK;4:3 pk.;
1714;429;100;;;FINAL;2;OK;3:4 pk.;
1715;429;95;;;PLACEMENT;3;OK;6:1;wynik meczu niepewny – źródła sprzeczne
1716;429;260;;;PLACEMENT;4;OK;1:6;
1717;429;208;;;PLACEMENT;5;OK;8:4;
1719;429;247;;;PLACEMENT;7;OK;4:2;
1745;435;3;;World All-Stars;;;EXH;1:2;
1746;436;214;;;FINAL;1;OK;22:20;
1747;436;248;;;FINAL;2;OK;20:22;
1748;436;222;;;PLACEMENT;3;OK;29:25;
1749;436;165;;;PLACEMENT;4;OK;25:29;
1750;436;260;;Szwecja B;PLACEMENT;5;OK;29:25;jedyna szwedzka drużyna w turnieju
1764;440;100;;;FINAL;1;ANN;2:54.20 ann.;doping A. Pettigrew
1773;442;100;;;FINAL;1;OK;2:0;
1774;442;145;;;FINAL;2;OK;0:2;
1775;442;243;;;PLACEMENT;3;OK;1:1 k. 4:2;
1776;442;211;;;PLACEMENT;4;OK;1:1 k. 2:4;
1793;447;100;;;FINAL;1;ANN;3:00.52 ann.;doping A. Pettigrew
1826;455;248;;;FINAL;1;OK;3:2;
1827;455;271;;;FINAL;2;OK;2:3;
1828;455;246;;;PLACEMENT;3;OK;6:5;
1829;455;259;;;PLACEMENT;4;OK;5:6;
1846;460;246;;;FINAL;1;OK;8:3;
1847;460;222;;;FINAL;2;OK;3:8;
1848;460;259;;;PLACEMENT;3;OK;5:4;
1849;460;263;;;PLACEMENT;4;OK;4:5;
1866;465;259;;;FINAL;1;OK;5:2;
1867;465;271;;;FINAL;2;OK;2:5;
1868;465;222;;;PLACEMENT;3;OK;5:5 pd. k. 2:0;
1869;465;246;;;PLACEMENT;4;OK;5:5 pd. k. 0:2;
1870;466;222;;;FINAL;1;OK;2:2 k. 5:3;
1871;466;263;;;FINAL;2;OK;2:2 k. 3:5;
1872;466;246;;;PLACEMENT;3;OK;2:2 k. 3:0;
1873;466;245;;;PLACEMENT;4;OK;2:2 k. 0:3;
1883;469;270;;;FINAL;2;OK;12:26;
1885;469;246;;;PLACEMENT;4;OK;0:42;
1887;470;245;;;FINAL;2;OK;0:33;
1889;470;200;;;PLACEMENT;4;OK;17:24;
1890;471;90;;;FINAL;1;OK;4:2;
1891;471;77;;;FINAL;2;OK;2:4;
1894;472;271;;;FINAL;1;OK;2:1 pd.;
1895;472;208;;;FINAL;2;OK;1:2 pd.;
1896;472;241;;;PLACEMENT;3;OK;3:2;
1897;472;199;;;PLACEMENT;4;OK;2:3;
1898;473;271;;;FINAL;1;OK;4:2;
1899;473;269;;;FINAL;2;OK;2:4;
1900;473;79;;;PLACEMENT;3;OK;4:2;
1901;473;260;;;PLACEMENT;4;OK;2:4;
1902;474;90;;;FINAL_GROUP;1;OK;2:1;
1903;474;79;;;FINAL_GROUP;2;OK;1:2;
1906;475;247;;;FINAL;1;OK;3:2;
1907;475;269;;;FINAL;2;OK;2:3;
1908;475;199;;;PLACEMENT;3;OK;3:1;
1909;475;90;;;PLACEMENT;4;OK;1:3;
1910;476;79;;;FINAL;1;OK;5:2;
1911;476;260;;;FINAL;2;OK;2:5;
1912;476;214;;;PLACEMENT;3;OK;6:3;
1913;476;247;;;PLACEMENT;4;OK;3:6;
1914;477;79;;;FINAL;1;OK;3:1;
1915;477;208;;;FINAL;2;OK;1:3;
1916;477;80;;;PLACEMENT;3;OK;1:0;
1917;477;228;;;PLACEMENT;4;OK;0:1;
1918;478;197;;;FINAL;1;OK;4:2 pd.;
1919;478;247;;;FINAL;2;OK;2:4 pd.;
1920;478;246;;;PLACEMENT;3;OK;2:1;
1921;478;273;;;PLACEMENT;4;OK;1:2;
1922;479;79;;;FINAL;1;OK;4:1;
1923;479;271;;;FINAL;2;OK;1:4;
1924;479;247;;;PLACEMENT;3;OK;1:0;
1925;479;90;;;PLACEMENT;4;OK;0:1;
1926;480;247;;;FINAL;1;OK;2:1;
1927;480;223;;;FINAL;2;OK;1:2;
1928;480;245;;;PLACEMENT;3;OK;1:0;
1929;480;79;;;PLACEMENT;4;OK;0:1;
1930;481;77;;;FINAL;1;OK;3:1 pd.;
1931;481;223;;;FINAL;2;OK;1:3 pd.;
1932;481;79;;;PLACEMENT;3;OK;2:1;
1933;481;271;;;PLACEMENT;4;OK;1:2;
1934;482;271;;;FINAL;1;OK;3:1;
1935;482;247;;;FINAL;2;OK;1:3;
1936;482;245;;;PLACEMENT;3;OK;3:2;
1937;482;214;;;PLACEMENT;4;OK;2:3;
1938;483;77;;;FINAL;1;OK;3:2;
1939;483;247;;;FINAL;2;OK;2:3;
1940;483;214;;;PLACEMENT;3;OK;4:2 pd.;
1941;483;200;;;PLACEMENT;4;OK;2:4 pd.;
1942;484;247;;;FINAL;1;OK;1:0;
1943;484;77;;;FINAL;2;OK;0:1;
1944;484;271;;;PLACEMENT;3;OK;2:1;
1945;484;197;;;PLACEMENT;4;OK;1:2;
1946;485;79;;;FINAL;1;OK;0:0 k. 3:2;
1947;485;271;;;FINAL;2;OK;0:0 k. 2:3;
1948;485;260;;;PLACEMENT;3;OK;4:0;
1949;485;205;;;PLACEMENT;4;OK;0:4;
1950;486;214;;;FINAL;1;OK;3:0;
1951;486;79;;;FINAL;2;OK;0:3;
1952;486;206;;;PLACEMENT;3;OK;2:1;
1953;486;223;;;PLACEMENT;4;OK;1:2;
1954;487;79;;;FINAL;1;OK;2:0;
1955;487;241;;;FINAL;2;OK;0:2;
1956;487;188;;;PLACEMENT;3;OK;3:2;
1957;487;165;;;PLACEMENT;4;OK;2:3;
1958;488;271;;;FINAL;1;OK;1:1 k. 5:3;
1959;488;214;;;FINAL;2;OK;1:1 k. 3:5;
1960;488;241;;;PLACEMENT;3;OK;3:1;
1961;488;246;;;PLACEMENT;4;OK;1:3;
1962;489;222;;;FINAL;1;OK;1:0 pd.;
1963;489;223;;;FINAL;2;OK;0:1 pd.;
1964;489;241;;;PLACEMENT;3;OK;3:2;
1965;489;90;;;PLACEMENT;4;OK;2:3;
1966;490;241;;;FINAL;1;OK;1:0 pd.;
1967;490;77;;;FINAL;2;OK;0:1 pd.;
1968;490;223;;;PLACEMENT;3;OK;3:0;
1969;490;79;;;PLACEMENT;4;OK;0:3;
1970;491;214;;;FINAL;1;OK;4:2;
1971;491;206;;;FINAL;2;OK;2:4;
1972;491;200;;;PLACEMENT;3;OK;2:0;
1973;491;197;;;PLACEMENT;4;OK;0:2;
1974;492;77;;;FINAL;1;OK;3:3 k. 4:2;
1975;492;214;;;FINAL;2;OK;3:3 k. 2:4;
1976;492;206;;;PLACEMENT;3;OK;2:1;
1977;492;45;;;PLACEMENT;4;OK;1:2;
1978;493;222;;;FINAL;1;OK;1:0;
1979;493;77;;;FINAL;2;OK;0:1;
1982;494;283;;;FINAL;1;OK;29:9;
1983;494;214;;;FINAL;2;OK;9:29;
1984;494;268;;;PLACEMENT;3;OK;22:21;
1985;494;274;;;PLACEMENT;4;OK;21:22;
1986;495;274;;;FINAL;1;OK;12:6;
1987;495;197;;;FINAL;2;OK;6:12;
1988;495;283;;;PLACEMENT;3;OK;13:6;
1989;495;258;;;PLACEMENT;4;OK;6:13;
1990;496;55;;;FINAL;1;OK;15:12 pd.;
1991;496;283;;;FINAL;2;OK;12:15 pd.;
1992;496;214;;;PLACEMENT;3;OK;19:9;
1993;496;197;;;PLACEMENT;4;OK;9:19;
1994;497;274;;;FINAL;1;OK;35:12;
1995;497;214;;;FINAL;2;OK;12:35;
1996;497;55;;;PLACEMENT;3;OK;22:18;
1997;497;283;;;PLACEMENT;4;OK;18:22;
1998;498;197;;;FINAL;1;OK;20:17 pd.;
1999;498;274;;;FINAL;2;OK;17:20 pd.;
2000;498;283;;;PLACEMENT;3;OK;40:13;
2001;498;214;;;PLACEMENT;4;OK;13:40;
2002;499;55;;;FINAL;1;OK;15:6;
2003;499;197;;;FINAL;2;OK;6:15;
2004;499;77;;;PLACEMENT;3;OK;34:10;
2005;499;214;;;PLACEMENT;4;OK;10:34;
2006;500;283;;;FINAL;1;OK;8:7;
2007;500;214;;;FINAL;2;OK;7:8;
2008;500;274;;;PLACEMENT;3;OK;21:18;
2009;500;268;;;PLACEMENT;4;OK;18:21;
2010;501;283;;;FINAL;1;OK;34:17;
2011;501;274;;;FINAL;2;OK;17:34;
2012;501;55;;;PLACEMENT;3;OK;24:13;
2013;501;77;;;PLACEMENT;4;OK;13:24;
2014;502;55;;;FINAL;1;OK;32:12;
2015;502;197;;;FINAL;2;OK;12:32;
2016;502;283;;;PLACEMENT;3;OK;40:17;
2017;502;268;;;PLACEMENT;4;OK;17:40;
2018;503;55;;;FINAL;1;OK;12:11;
2019;503;283;;;FINAL;2;OK;11:12;
2020;503;197;;;PLACEMENT;3;OK;26:23;
2021;503;77;;;PLACEMENT;4;OK;23:26;
3025;751;273;;;FINAL;1;OK;2:1 pd.;
3026;751;228;;;FINAL;2;OK;1:2 pd.;
3027;751;208;;;PLACEMENT;3;OK;2:0;
3028;751;214;;;PLACEMENT;4;OK;0:2;
3029;752;222;;;FINAL;1;OK;2:1;
3030;752;273;;;FINAL;2;OK;1:2;
3031;752;269;;;PLACEMENT;3;OK;3:1 pd.;
3032;752;211;;;PLACEMENT;4;OK;1:3 pd.;
3033;753;271;;;FINAL;1;OK;1:1 powt. 2:0;
3034;753;228;;;FINAL;2;OK;1:1 powt. 0:2;
3035;753;197;;;PLACEMENT;3;OK;2:0;
3036;753;273;;;PLACEMENT;4;OK;0:2;
3037;754;247;;;FINAL;1;OK;3:0;
3038;754;273;;;FINAL;2;OK;0:3;
3039;754;200;;;PLACEMENT;3;OK;2:1;
3040;754;269;;;PLACEMENT;4;OK;1:2;
3041;755;208;;;FINAL;1;OK;2:2 k. 5:3;
3042;755;247;;;FINAL;2;OK;2:2 k. 3:5;
3043;755;223;;;PLACEMENT;3;OK;3:2 pd.;
3044;755;228;;;PLACEMENT;4;OK;2:3 pd.;
3045;756;247;;;FINAL;1;OK;2:1;
3046;756;200;;;FINAL;2;OK;1:2;
3047;756;208;;;PLACEMENT;3;OK;1:1 k. 9:8;
3048;756;271;;;PLACEMENT;4;OK;1:1 k. 8:9;
3049;757;214;;;FINAL;1;OK;2:0;
3050;757;222;;;FINAL;2;OK;0:2;
3053;758;223;;;FINAL;1;OK;2:0;
3054;758;273;;;FINAL;2;OK;0:2;
3057;759;211;;;FINAL;1;OK;2:0;
3058;759;241;;;FINAL;2;OK;0:2;
3061;760;241;;;FINAL;1;OK;2:1 zł. gol;
3062;760;209;;;FINAL;2;OK;1:2 zł. gol;
3065;761;214;;;FINAL;1;OK;2:1 zł. gol;
3066;761;271;;;FINAL;2;OK;1:2 zł. gol;
3069;762;220;;;FINAL;1;OK;1:0;
3070;762;246;;;FINAL;2;OK;0:1;
3073;763;222;;;FINAL;1;OK;1:0;
3074;763;241;;;FINAL;2;OK;0:1;
3077;764;222;;;FINAL;1;OK;4:0;
3078;764;271;;;FINAL;2;OK;0:4;
3081;765;246;;;FINAL;1;OK;1:0 pd.;
3082;765;214;;;FINAL;2;OK;0:1 pd.;
3085;766;271;;;FINAL;1;OK;1:1 k. 3:2;
3086;766;197;;;FINAL;2;OK;1:1 k. 2:3;
3089;767;222;;;FINAL;1;OK;2:1;
3090;767;197;;;FINAL;2;OK;1:2;
3668;912;259;;;FINAL;1;OK;2:0;
3669;912;208;;;FINAL;2;OK;0:2;
4307;1079;90;;;FINAL;1;OK;2:1;
4308;1079;79;;;FINAL;2;OK;1:2;
4311;1080;77;;;FINAL;1;OK;3:1;
4312;1080;137;;;FINAL;2;OK;1:3;
4313;1080;100;;;PLACEMENT;3;OK;5:2;
4314;1080;73;;;PLACEMENT;4;OK;2:5;
4315;1081;211;;;FINAL;1;OK;2:0;
4316;1081;77;;;FINAL;2;OK;0:2;
4317;1081;97;;;PLACEMENT;3;OK;1:1 k. 5:4;
4318;1081;51;;;PLACEMENT;4;OK;1:1 k. 4:5;
4319;1082;79;;;FINAL;1;OK;6:0;
4320;1082;274;;;FINAL;2;OK;0:6;
4321;1082;209;;;PLACEMENT;3;OK;1:0;
4322;1082;90;;;PLACEMENT;4;OK;0:1;
4323;1083;97;;;FINAL;1;OK;4:3;
4324;1083;79;;;FINAL;2;OK;3:4;
4325;1083;100;;;PLACEMENT;3;OK;2:0;
4326;1083;137;;;PLACEMENT;4;OK;0:2;
4327;1084;214;;;FINAL;1;OK;1:0;
4328;1084;157;;;FINAL;2;OK;0:1;
4329;1084;274;;;PLACEMENT;3;OK;1:0;
4330;1084;79;;;PLACEMENT;4;OK;0:1;
4331;1085;214;;;FINAL;1;OK;1:0 zł. gol;
4332;1085;35;;;FINAL;2;OK;0:1 zł. gol;
4333;1085;188;;;PLACEMENT;3;OK;2:1;
4334;1085;86;;;PLACEMENT;4;OK;1:2;
4335;1086;79;;;FINAL;1;OK;4:1;
4336;1086;77;;;FINAL;2;OK;1:4;
4337;1086;241;;;PLACEMENT;3;OK;4:3 pd.;
4338;1086;97;;;PLACEMENT;4;OK;3:4 pd.;
4339;1087;79;;;FINAL;1;OK;3:2;
4340;1087;100;;;FINAL;2;OK;2:3;
4341;1087;222;;;PLACEMENT;3;OK;3:2 pd.;
4342;1087;55;;;PLACEMENT;4;OK;2:3 pd.;
4343;1088;79;;;FINAL;1;OK;3:0;
4344;1088;222;;;FINAL;2;OK;0:3;
4345;1088;271;;;PLACEMENT;3;OK;2:2 k. 3:2;
4346;1088;90;;;PLACEMENT;4;OK;2:2 k. 2:3;
4347;1089;241;;;FINAL;1;OK;1:0;
4348;1089;80;;;FINAL;2;OK;0:1;
4349;1089;246;;;PLACEMENT;3;OK;2:1 pd.;
4350;1089;97;;;PLACEMENT;4;OK;1:2 pd.;
4351;1090;246;;;FINAL;1;OK;1:0;
4352;1090;223;;;FINAL;2;OK;0:1;
4353;1090;197;;;PLACEMENT;3;OK;0:0 k. 6:5;
4354;1090;259;;;PLACEMENT;4;OK;0:0 k. 5:6;
4355;1091;214;;;FINAL;1;OK;2:1;
4356;1091;222;;;FINAL;2;OK;1:2;
4357;1091;271;;;PLACEMENT;3;OK;2:1;
4358;1091;200;;;PLACEMENT;4;OK;1:2;
4359;1092;222;;;FINAL;1;OK;0:0 k. 5:4;
4360;1092;206;;;FINAL;2;OK;0:0 k. 4:5;
4361;1092;271;;;PLACEMENT;3;OK;3:2;
4362;1092;223;;;PLACEMENT;4;OK;2:3;
4363;1093;246;;;FINAL;1;OK;2:2 k. 5:3;
4364;1093;222;;;FINAL;2;OK;2:2 k. 3:5;
4365;1093;214;;;PLACEMENT;3;OK;2:0;
4366;1093;241;;;PLACEMENT;4;OK;0:2;
4545;1137;211;;;FINAL;3;OK;39.56;ukończyły tylko 3 drużyny | DNF: Holandia, Niemcy | DSQ: Brazylia, Ghana, RPA
4658;1166;203;;;FINAL;1;OK;2:1;Roubaix 25-29 V 1911 | nieoficjalne ME organizowane przez UIAFA (konkurencja FIFA), wystawa Nord 1911 | po drodze 6:1 z Belgią w Brukseli (Belgia potem wycofana)
4659;1166;197;;AFA;FINAL;2;OK;1:2;reprezentacja Amateur Football Alliance, nie amatorska reprezentacja FA | półfinał 2:1 z Francją Płn.
4660;1166;214;;USFSA;SEMIFINAL;3;OK;1:4;bez meczu o 3. miejsce | miejsce dzielone
4661;1166;214;(2);Lwy Flandrii (Lions des Flandres);SEMIFINAL;3;OK;1:2;Francja Płn. | weszła za wycofaną Szwajcarię, miejsce dzielone
6515;1628;244;;;FINAL;1;OK;41.37 WR;
6523;1630;244;;;FINAL;1;OK;3:19.49 CR;
7850;1970;259;;;FINAL;2;OK;0:23;
7852;1970;260;;;PLACEMENT;4;OK;2:10;
7854;1971;211;;;FINAL;2;OK;4:11;
7856;1971;214;;;PLACEMENT;4;OK;4:21;
7858;1972;260;;;FINAL;2;OK;8:19;
7860;1972;199;;;PLACEMENT;4;OK;10:12;
7862;1973;259;;;FINAL;2;OK;13:25;
7864;1973;260;;;PLACEMENT;4;OK;10:13;
7866;1974;250;;;FINAL;2;OK;11:14;
7868;1974;199;;;PLACEMENT;4;OK;9:18;
7870;1975;247;;;FINAL;2;OK;7:14;
7872;1975;245;;;PLACEMENT;4;OK;6:10;
7882;1978;247;;;FINAL;2;OK;5:6;
7886;1979;199;;;FINAL;2;OK;2:10;
8406;2112;247;;;FINAL;2;OK;14:17;
8408;2112;259;;;PLACEMENT;4;OK;11:24;
8410;2113;208;;;FINAL;2;OK;12:22;
8412;2113;211;;;PLACEMENT;4;OK;13:16;
8414;2114;208;;;FINAL;2;OK;8:9 pd.;
8416;2114;241;;;PLACEMENT;4;OK;14:17;wspólna drużyna RFN i NRD
8418;2115;260;;;FINAL;2;OK;22:25;
8420;2115;247;;;PLACEMENT;4;OK;15:22;
8422;2116;211;;;FINAL;2;OK;11:14;
8424;2116;273;;;PLACEMENT;4;OK;19:21 pd.;
8426;2117;244;;;FINAL;2;OK;12:13 pd.;
8428;2117;211;;;PLACEMENT;4;OK;12:29;
8430;2118;244;;;FINAL;2;OK;12:14;
8432;2118;245;;;PLACEMENT;4;OK;16:18;
8434;2119;273;;;FINAL;2;OK;19:20;
8436;2119;211;;;PLACEMENT;4;OK;15:19;
8438;2120;228;;;FINAL;2;OK;27:30 pd.;
8440;2120;211;;;PLACEMENT;4;OK;22:23;
8442;2121;269;;;FINAL;2;OK;22:24;
8444;2121;260;;;PLACEMENT;4;OK;23:24;
8446;2122;273;;;FINAL;2;OK;23:27;
8448;2122;228;;;PLACEMENT;4;OK;21:27;
8450;2123;214;;;FINAL;2;OK;19:28;
8452;2123;259;;;PLACEMENT;4;OK;19:26;
8454;2124;206;;;FINAL;2;OK;19:23;
8456;2124;241;;;PLACEMENT;4;OK;20:26;
8458;2125;260;;;FINAL;2;OK;21:23;
8460;2125;269;;;PLACEMENT;4;OK;27:28;
8462;2126;248;;;FINAL;2;OK;24:25;
8464;2126;222;;;PLACEMENT;4;OK;24:27;
8466;2127;260;;;FINAL;2;OK;25:28 pd.;
8468;2127;26;;;PLACEMENT;4;OK;17:27;
8470;2128;241;;;FINAL;2;OK;31:34;
8472;2128;222;;;PLACEMENT;4;OK;22:27;
8474;2129;206;;;FINAL;2;OK;34:40;
8476;2129;69;;;PLACEMENT;4;OK;25:26;
8478;2130;245;;;FINAL;2;OK;24:29;
8480;2130;214;;;PLACEMENT;4;OK;27:34;
8482;2131;206;;;FINAL;2;OK;19:24;
8484;2131;211;;;PLACEMENT;4;OK;23:31;
8486;2132;211;;;FINAL;2;OK;35:37 pd.;
8488;2132;260;;;PLACEMENT;4;OK;23:24;
8490;2133;211;;;FINAL;2;OK;19:35;
8492;2133;257;;;PLACEMENT;4;OK;26:31;
8494;2134;162;;;FINAL;2;OK;22:25;
8496;2134;222;;;PLACEMENT;4;OK;28:29 pd.;
8498;2135;243;;;FINAL;2;OK;26:33;
8500;2135;206;;;PLACEMENT;4;OK;30:31;
8502;2136;243;;;FINAL;2;OK;22:31;
8504;2136;241;;;PLACEMENT;4;OK;25:26;
8506;2137;260;;;FINAL;2;OK;24:26;
8508;2137;214;;;PLACEMENT;4;OK;29:35;
8510;2138;214;;;FINAL;2;OK;29:34;
8512;2138;260;;;PLACEMENT;4;OK;36:39;
8514;2139;206;;;FINAL;2;OK;26:32;
8516;2139;246;;;PLACEMENT;4;OK;34:35;
8518;2140;269;;;FINAL;2;OK;1:7;
8520;2140;247;;;PLACEMENT;4;OK;6:9;
8522;2141;211;;;FINAL;2;OK;5:8;
8524;2141;228;;;PLACEMENT;4;OK;5:6;
8526;2142;228;;;FINAL;2;OK;3:5;
8528;2142;208;;;PLACEMENT;4;OK;10:11;
8530;2143;228;;;FINAL;2;OK;8:11;
8532;2143;250;;;PLACEMENT;4;OK;11:12 pd.;
8534;2144;250;;;FINAL;2;OK;11:16;
8536;2144;269;;;PLACEMENT;4;OK;12:20;
8550;2148;208;;;FINAL;2;OK;22:30;
8552;2148;244;;;PLACEMENT;4;OK;19:23;
8554;2149;228;;;FINAL;2;OK;22:24;
8556;2149;247;;;PLACEMENT;4;OK;19:25;
8558;2150;211;;;FINAL;2;OK;21:22 pd.;
8560;2150;250;;;PLACEMENT;4;OK;19:20;
8562;2151;269;;;FINAL;2;OK;20:25;
8564;2151;243;;;PLACEMENT;4;OK;24:25;
8566;2152;243;;;FINAL;2;OK;20:33;
8568;2152;248;;;PLACEMENT;4;OK;25:27;
8570;2153;214;;;FINAL;2;OK;24:25 pd.;
8572;2153;250;;;PLACEMENT;4;OK;28:31 pd.;
8574;2154;243;;;FINAL;2;OK;25:30;
8576;2154;211;;;PLACEMENT;4;OK;40:42 pd.;
8578;2155;269;;;FINAL;2;OK;29:32 pd.;
8580;2155;263;;;PLACEMENT;4;OK;29:31;
8582;2156;250;;;FINAL;2;OK;23:28;
8584;2156;211;;;PLACEMENT;4;OK;24:27;
8586;2157;243;;;FINAL;2;OK;24:29;
8588;2157;250;;;PLACEMENT;4;OK;35:36 pd.;
8590;2158;214;;;FINAL;2;OK;22:25;
8592;2158;222;;;PLACEMENT;4;OK;26:31;
8594;2159;214;;;FINAL;2;OK;24:32;
8596;2159;211;;;PLACEMENT;4;OK;18:24;
8598;2160;253;;;FINAL;2;OK;20:22;
8600;2160;245;;;PLACEMENT;4;OK;26:30;
8602;2161;223;;;FINAL;2;OK;23:31;
8604;2161;245;;;PLACEMENT;4;OK;22:31;
8606;2162;243;;;FINAL;2;OK;21:23;
8608;2162;260;;;PLACEMENT;4;OK;21:24;
8610;2163;222;;;FINAL;2;OK;29:30;
8612;2163;243;;;PLACEMENT;4;OK;28:33;
8614;2164;214;;;FINAL;2;OK;22:29;
8616;2164;222;;;PLACEMENT;4;OK;28:35;
8618;2165;243;;;FINAL;2;OK;28:31;
8620;2165;260;;;PLACEMENT;4;OK;27:28;
8622;2166;241;;;FINAL;2;OK;20:23;
8624;2166;223;;;PLACEMENT;4;OK;31:33 pd.;
8626;2167;248;;;FINAL;2;OK;21:34;
8628;2167;211;;;PLACEMENT;4;OK;23:24;
8630;2168;222;;;FINAL;2;OK;22:23;
8632;2168;260;;;PLACEMENT;4;OK;25:26;
8634;2169;222;;;FINAL;2;OK;23:25;
8636;2169;248;;;PLACEMENT;4;OK;28:30 pd.;
8638;2170;248;;;FINAL;2;OK;31:32 pd.;
8640;2170;214;;;PLACEMENT;4;OK;23:24;
8642;2171;241;;;FINAL;2;OK;31:33 pd.;
8644;2171;226;;;PLACEMENT;4;OK;22:29;
8646;2172;257;;;FINAL;2;OK;25:30;
8648;2172;206;;;PLACEMENT;4;OK;27:31;
8650;2173;222;;;FINAL;2;OK;23:31;
8652;2173;206;;;PLACEMENT;4;OK;27:32;
8654;2174;206;;;FINAL;2;OK;20:24;
8656;2174;241;;;PLACEMENT;4;OK;26:36;
8658;2175;206;;;FINAL;2;OK;21:25;
8660;2175;245;;;PLACEMENT;4;OK;26:29;
8662;2176;253;;;FINAL;2;OK;19:21;
8664;2176;222;;;PLACEMENT;4;OK;27:31;
8666;2177;211;;;FINAL;2;OK;32:41;
8668;2177;206;;;PLACEMENT;4;OK;28:29;
8670;2178;222;;;FINAL;2;OK;17:24;
8672;2178;243;;;PLACEMENT;4;OK;24:31;
8674;2179;260;;;FINAL;2;OK;23:29;
8676;2179;211;;;PLACEMENT;4;OK;29:32;
8678;2180;206;;;FINAL;2;OK;20:22;
8680;2180;257;;;PLACEMENT;4;OK;20:28;
8682;2181;222;;;FINAL;2;OK;26:27;
8684;2181;214;;;PLACEMENT;4;OK;32:35 pd.;
8686;2182;211;;;FINAL;2;OK;31:33 pd.;
8688;2182;241;;;PLACEMENT;4;OK;31:34;
8690;2183;241;;;FINAL;2;OK;27:34;
8692;2183;226;;;PLACEMENT;4;OK;33:34;
8694;2184;241;;;FINAL;2;OK;23:27;
8696;2184;269;;;PLACEMENT;4;OK;19:24;
8698;2185;243;;;FINAL;2;OK;23:25;
8700;2185;241;;;PLACEMENT;4;OK;23:30;
8702;2186;211;;;FINAL;2;OK;16:24;
8704;2186;199;;;PLACEMENT;4;OK;24:30;
8706;2187;263;;;FINAL;2;OK;30:32 pd.;
8708;2187;250;;;PLACEMENT;4;OK;16:21;
8710;2188;243;;;FINAL;2;OK;22:25;
8712;2188;248;;;PLACEMENT;4;OK;22:27;
8714;2189;211;;;FINAL;2;OK;25:27;
8716;2189;248;;;PLACEMENT;4;OK;25:29;
8718;2190;248;;;FINAL;2;OK;24:27;
8720;2190;241;;;PLACEMENT;4;OK;25:29;
8722;2191;222;;;FINAL;2;OK;21:34;
8724;2191;241;;;PLACEMENT;4;OK;21:24;
8726;2192;260;;;FINAL;2;OK;20:25;
8728;2192;211;;;PLACEMENT;4;OK;15:16;
8730;2193;243;;;FINAL;2;OK;31:34 pd.;
8732;2193;253;;;PLACEMENT;4;OK;38:41 pd.;
8734;2194;222;;;FINAL;2;OK;25:28;
8736;2194;207;;;PLACEMENT;4;OK;23:25;
8738;2195;223;;;FINAL;2;OK;29:30;
8740;2195;211;;;PLACEMENT;4;OK;22:25;
8742;2196;248;;;FINAL;2;OK;21:24;
8744;2196;250;;;PLACEMENT;4;OK;20:24;
8746;2197;214;;;FINAL;2;OK;20:22;
8748;2197;211;;;PLACEMENT;4;OK;19:25;
8750;2198;211;;;FINAL;2;OK;25:27;
8752;2198;214;;;PLACEMENT;4;OK;25:27 pd.;
8754;2199;211;;;FINAL;2;OK;23:31;
8756;2199;214;;;PLACEMENT;4;OK;24:25;
8758;2200;188;;;FINAL;2;OK;1:2;
8760;2200;206;;;PLACEMENT;4;OK;1:2;
8762;2201;188;;;FINAL;2;OK;1:2;
8766;2202;188;;;FINAL;2;OK;0:2;
8768;2202;26;;;PLACEMENT;4;OK;1:2;
8770;2203;241;;;FINAL;2;OK;0:2;
8772;2203;205;;;PLACEMENT;4;OK;0:2;
8773;2204;206;;;FINAL;1;OK;2:1;
8774;2204;79;;;FINAL;2;OK;1:2;
8776;2204;26;;;PLACEMENT;4;OK;0:2;
8778;2205;222;;;FINAL;2;OK;0:2;
8780;2205;271;;;PLACEMENT;4;OK;1:2;
8782;2206;269;;;FINAL;2;OK;0:2;
8784;2206;26;;;PLACEMENT;4;OK;1:2;
8786;2207;211;;;FINAL;2;OK;0:2;
8788;2207;263;;;PLACEMENT;4;OK;0:2;
8790;2208;263;;;FINAL;2;OK;1:2;
8792;2208;248;;;PLACEMENT;4;OK;0:2;
8794;2209;211;;;FINAL;2;OK;0:2;
8796;2209;269;;;PLACEMENT;4;OK;0:2;
8798;2210;206;;;FINAL;2;OK;1:2;
8800;2210;211;;;PLACEMENT;4;OK;1:2;
8802;2211;269;;;FINAL;2;OK;0:2;
8804;2211;263;;;PLACEMENT;4;OK;1:2;
8806;2212;79;;;FINAL;2;OK;0:2;
8808;2212;269;;;PLACEMENT;4;OK;1:2;
8810;2213;79;;;FINAL;2;OK;1:2;
8812;2213;269;;;PLACEMENT;4;OK;1:2;
8814;2214;206;;;FINAL;2;OK;0:2;
8816;2214;260;;;PLACEMENT;4;OK;0:2;
8818;2215;243;;;FINAL;2;OK;1:2;
8820;2215;222;;;PLACEMENT;4;OK;0:2;
8822;2216;211;;;FINAL;2;OK;0:2;
8824;2216;220;;;PLACEMENT;4;OK;0:2;
8826;2217;222;;;FINAL;2;OK;0:2;
8828;2217;220;;;PLACEMENT;4;OK;1:2;
8830;2218;211;;;FINAL;2;OK;1:2;
8832;2218;241;;;PLACEMENT;4;OK;0:2;
8834;2219;77;;;FINAL;2;OK;0:2;
8836;2219;211;;;PLACEMENT;4;OK;0:2;
8838;2220;79;;;FINAL;2;OK;0:2;
8840;2220;206;;;PLACEMENT;4;OK;1:2;
8842;2221;211;;;FINAL;2;OK;1:2;
8844;2221;79;;;PLACEMENT;4;OK;0:2;
8846;2222;222;;;FINAL;2;OK;1:2;
8848;2222;248;;;PLACEMENT;4;OK;1:2;
8850;2223;241;;;FINAL;2;OK;1:2;
8852;2223;255;;;PLACEMENT;4;OK;1:2;
8854;2224;248;;;FINAL;2;OK;0:2;
8856;2224;263;;;PLACEMENT;4;OK;0:2;
8858;2225;188;;;FINAL;2;OK;1:2;
8860;2225;241;;;PLACEMENT;4;OK;0:2;
8862;2226;241;;;FINAL;2;OK;0:2;
8864;2226;222;;;PLACEMENT;4;OK;1:2;
8866;2227;206;;;FINAL;2;OK;0:2;
8868;2227;271;;;PLACEMENT;4;OK;0:2;
8870;2228;269;;;FINAL;2;OK;1:2;
8872;2228;241;;;PLACEMENT;4;OK;1:2;
8874;2229;248;;;FINAL;2;OK;0:2;
8876;2229;188;;;PLACEMENT;4;OK;0:2;
8878;2230;206;;;FINAL;2;OK;1:2;
8880;2230;253;;;PLACEMENT;4;OK;1:2;
8882;2231;241;;;FINAL;2;OK;1:2;
8884;2231;248;;;PLACEMENT;4;OK;0:2;
8886;2232;248;;;FINAL;2;OK;0:2;
8888;2232;211;;;PLACEMENT;4;OK;0:2;
8890;2233;243;;;FINAL;2;OK;1:2;
8892;2233;263;;;PLACEMENT;4;OK;0:2;
8894;2234;248;;;FINAL;2;OK;0:2;
8896;2234;263;;;PLACEMENT;4;OK;1:2;
8898;2235;211;;;FINAL;2;OK;1:2;
8900;2235;243;;;PLACEMENT;4;OK;1:2;
8902;2236;248;;;FINAL;2;OK;0:2;
8904;2236;253;;;PLACEMENT;4;OK;1:2;
8906;2237;211;;;FINAL;2;OK;1:2;
8908;2237;263;;;PLACEMENT;4;OK;1:2;
8910;2238;222;;;FINAL;2;OK;1:2;
8912;2238;269;;;PLACEMENT;4;OK;1:2;
8914;2239;243;;;FINAL;2;OK;1:2;
8916;2239;222;;;PLACEMENT;4;OK;1:2;
8918;2240;248;;;FINAL;2;OK;0:2;
8920;2240;269;;;PLACEMENT;4;OK;0:2;
8922;2241;245;;;FINAL;2;OK;0:2;
8924;2241;211;;;PLACEMENT;4;OK;1:2;
8926;2242;243;;;FINAL;2;OK;0:2;
8928;2242;248;;;PLACEMENT;4;OK;0:2;
8930;2243;269;;;FINAL;2;OK;0:2;
8932;2243;206;;;PLACEMENT;4;OK;0:2;
8934;2244;206;;;FINAL;2;OK;0:2;
8936;2244;222;;;PLACEMENT;4;OK;1:2;
8938;2245;211;;;FINAL;2;OK;0:2;
8940;2245;243;;;PLACEMENT;4;OK;0:2;
8942;2246;241;;;FINAL;2;OK;0:2;
8944;2246;246;;;PLACEMENT;4;OK;0:2;
8946;2247;223;;;FINAL;2;OK;1:2;
8948;2247;246;;;PLACEMENT;4;OK;1:2;
8950;2248;222;;;FINAL;2;OK;1:2;
8952;2248;269;;;PLACEMENT;4;OK;1:2;
8954;2249;243;;;FINAL;2;OK;1:2;
8956;2249;223;;;PLACEMENT;4;OK;1:2;
8958;2250;26;;;FINAL;2;OK;1:2;
8960;2250;80;;;PLACEMENT;4;OK;0:2;
8962;2251;100;;;FINAL;2;OK;0:2;
8964;2251;214;;;PLACEMENT;4;OK;0:2;
8966;2252;157;;;FINAL;2;OK;1:2;
8968;2252;80;;;PLACEMENT;4;OK;1:2;
8970;2253;223;;;FINAL;2;OK;10:18;
8972;2253;152;;;PLACEMENT;4;OK;14:15;
8977;2255;79;;;FINAL;1;OK;9:3;
8978;2255;248;;;FINAL;2;OK;3:9;
8979;2255;155;;;PLACEMENT;3;OK;5:5 k. 3:1;
8980;2255;271;;;PLACEMENT;4;OK;5:5 k. 1:3;
8981;2256;222;;;FINAL;1;OK;3:2;
8982;2256;270;;;FINAL;2;OK;2:3;
8983;2256;79;;;PLACEMENT;3;OK;4:3;
8984;2256;248;;;PLACEMENT;4;OK;3:4;
8994;2259;250;;;FINAL;2;OK;13:15;
8996;2259;228;;;PLACEMENT;4;OK;22:18;
8998;2260;247;;;FINAL;2;OK;11:15;
9000;2260;208;;;PLACEMENT;4;OK;19:21;
9004;2261;208;;;PLACEMENT;4;OK;21:23;
9008;2262;250;;;PLACEMENT;4;OK;19:21;
9012;2263;269;;;PLACEMENT;4;OK;22:24;
9014;2264;244;;;FINAL;2;OK;21:34;
9016;2264;228;;;PLACEMENT;4;OK;22:35;
9025;2267;241;;;FINAL;2;OK;16:18;
9027;2267;214;;;PLACEMENT;4;OK;20:25;
9029;2268;214;;;FINAL;2;OK;16:18;
9031;2268;255;;;PLACEMENT;4;OK;24:26;
9033;2269;206;;;FINAL;2;OK;26:27;
9035;2269;211;;;PLACEMENT;4;OK;23:27;
9037;2270;248;;;FINAL;2;OK;20:30;
9039;2270;206;;;PLACEMENT;4;OK;26:27;
9041;2271;241;;;FINAL;2;OK;28:29;
9043;2271;206;;;PLACEMENT;4;OK;21:24;
9045;2272;214;;;FINAL;2;OK;22:29;
9047;2272;206;;;PLACEMENT;4;OK;33:35;
9049;2273;260;;;FINAL;2;OK;26:27;
9051;2273;248;;;PLACEMENT;4;OK;27:36;
9071;2278;208;;;PLACEMENT;4;OK;15:12;
9073;2279;245;;;FINAL;2;OK;16:17;
9075;2279;273;;;PLACEMENT;4;OK;19:23;
9077;2280;245;;;FINAL;2;OK;17:25;
9079;2280;269;;;PLACEMENT;4;OK;19:24;
9081;2281;211;;;FINAL;2;OK;24:27;
9083;2281;260;;;PLACEMENT;4;OK;20:22;
9085;2282;244;;;FINAL;2;OK;17:18;
9087;2282;226;;;PLACEMENT;4;OK;20:23;
9089;2283;228;;;FINAL;2;OK;23:28;
9091;2283;272;;;PLACEMENT;4;OK;17:23;
9093;2284;248;;;FINAL;2;OK;21:23;
9095;2284;26;;;PLACEMENT;4;OK;21:30;
9097;2285;248;;;FINAL;2;OK;22:23;
9099;2285;214;;;PLACEMENT;4;OK;25:34;
9101;2286;211;;;FINAL;2;OK;24:28;
9102;2286;241;;;PLACEMENT;3;OK;30:30 k. 35:34;
9103;2286;248;;;PLACEMENT;4;OK;30:30 k. 34:35;
9105;2287;211;;;FINAL;2;OK;23:27;
9107;2287;241;;;PLACEMENT;4;OK;27:34;
9108;2288;206;;;FINAL;1;OK;29:29 k. 33:31;
9109;2288;69;;;FINAL;2;OK;29:29 k. 31:33;
9111;2288;211;;;PLACEMENT;4;OK;24:26;
9113;2289;260;;;FINAL;2;OK;28:34;
9115;2289;243;;;PLACEMENT;4;OK;29:35;
9121;2291;247;;;FINAL;2;OK;1:3;
9123;2291;200;;;PLACEMENT;4;OK;1:2;
9125;2292;271;;;FINAL;2;OK;2:3;
9127;2292;100;;;PLACEMENT;4;OK;0:1;
9129;2293;100;;;FINAL;2;OK;0:1;
9131;2293;157;;;PLACEMENT;4;OK;1:2;
9133;2294;271;;;FINAL;2;OK;1:2 pd.;
9135;2294;214;;;PLACEMENT;4;OK;0:1;
9137;2295;214;;;FINAL;2;OK;1:2;
9139;2295;206;;;PLACEMENT;4;OK;1:2;
9141;2296;214;;;FINAL;2;OK;14:26;
9143;2296;200;;;PLACEMENT;4;OK;8:21;
9145;2297;222;;;FINAL;2;OK;20:21;
9147;2297;206;;;PLACEMENT;4;OK;14:17;
9149;2298;246;;;FINAL;2;OK;21:22;
9151;2298;223;;;PLACEMENT;4;OK;6:14;
9153;2299;214;;;FINAL;2;OK;8:9, 9:5, 4:6;
9155;2299;222;;;PLACEMENT;4;OK;6:2, 4:5, 4:5;
9157;2300;222;;;FINAL;2;OK;7:9, 8:9;
9159;2300;214;;;PLACEMENT;4;OK;8:9, 5:6;
9161;2301;246;;;FINAL;2;OK;11:14;
9163;2301;260;;;PLACEMENT;4;OK;12:15;
9165;2302;246;;;FINAL;2;OK;10:19;
9167;2302;271;;;PLACEMENT;4;OK;7:13;
9169;2303;206;;;FINAL;2;OK;7:20;
9171;2303;269;;;PLACEMENT;4;OK;5:13;
9173;2304;246;;;FINAL;2;OK;8:9;
9175;2304;223;;;PLACEMENT;4;OK;3:6;
9177;2305;274;;;FINAL;2;OK;17:21;
9181;2306;55;;;FINAL;2;OK;21:24;
9185;2307;274;;;FINAL;2;OK;12:31;
9189;2308;283;;;FINAL;2;OK;19:29;
9193;2309;77;;;FINAL;2;OK;12:19;
9197;2310;283;;;FINAL;2;OK;10:15;
9201;2311;197;;;FINAL;2;OK;0:33;
9205;2312;95;;;FINAL;2;OK;12:29;
9209;2313;197;;;FINAL;2;OK;12:33;
9213;2314;214;;;FINAL;2;OK;0:29;
9217;2315;283;;;FINAL;2;OK;12:29;
9221;2316;283;;;FINAL;2;OK;22:24;
9225;2317;150;;;FINAL;2;OK;14:24;
9227;2317;214;;;PLACEMENT;4;OK;7:19;
9229;2318;214;;;FINAL;2;OK;21:26;
9231;2318;241;;;PLACEMENT;4;OK;24:28;
9233;2319;271;;;FINAL;2;OK;14:21;
9235;2319;258;;;PLACEMENT;4;OK;7:14;
9237;2320;248;;;FINAL;2;OK;26:28;
9239;2320;214;;;PLACEMENT;4;OK;24:28;
9241;2321;248;;;FINAL;2;OK;7:19;
9243;2321;214;;;PLACEMENT;4;OK;5:14;
9245;2322;214;;;FINAL;2;OK;10:35;
9247;2322;222;;;PLACEMENT;4;OK;12:17;
9249;2323;268;;;FINAL;2;OK;12:26;
9251;2323;224;;;PLACEMENT;4;OK;7:26;
9253;2324;214;;;FINAL;2;OK;19:26;
9255;2324;222;;;PLACEMENT;4;OK;12:19;
9257;2325;214;;;FINAL;2;OK;5:12;
9259;2325;222;;;PLACEMENT;4;OK;10:22;
9323;2341;214;;;FINAL;2;OK;12:21;
9325;2341;260;;;PLACEMENT;4;OK;0:5;
9327;2342;271;;;FINAL;2;OK;7:38;
9329;2342;222;;;PLACEMENT;4;OK;14:27;
9331;2343;222;;;FINAL;2;OK;0:14;
9333;2343;260;;;PLACEMENT;4;OK;7:21;
9335;2344;197;;;FINAL;2;OK;7:10;
9337;2344;224;;;PLACEMENT;4;OK;0:10;
9339;2345;197;;;FINAL;2;OK;5:19;
9341;2345;268;;;PLACEMENT;4;OK;0:10;
9343;2346;223;;;FINAL;2;OK;0:52;
9345;2346;222;;;PLACEMENT;4;OK;5:10;
9347;2347;222;;;FINAL;2;OK;12:20;
9349;2347;241;;;PLACEMENT;4;OK;10:35;
9351;2348;223;;;FINAL;2;OK;12:28;
9353;2348;271;;;PLACEMENT;4;OK;0:12;
9355;2349;222;;;FINAL;2;OK;7:17;
9357;2349;248;;;PLACEMENT;4;OK;0:12;
9581;2405;274;;;FINAL;2;OK;8:24;Wallaroos
9585;2406;283;;;FINAL;2;OK;18:28;Marlborough
9589;2407;283;;;FINAL;2;OK;10:14;Manawatu
9593;2408;287;;;FINAL;2;OK;3:39;
9597;2409;258;;;FINAL;2;OK;8:12;Co-Optimists
9601;2410;274;;;FINAL;2;OK;10:12;
9605;2411;258;;;FINAL;2;OK;14:18;Scottish Border Club
9609;2412;275;;;FINAL;2;OK;4:14;
9613;2413;283;;;FINAL;2;OK;0:26;
9617;2414;270;;;FINAL;2;OK;10:24;Public School Wanderers
9621;2415;214;;;FINAL;2;OK;12:32;French Barbarians
9625;2416;275;;;FINAL;2;OK;6:12;
9629;2417;283;;;FINAL;2;OK;12:13;
9633;2418;274;;;FINAL;2;OK;10:22;
9637;2419;283;;;FINAL;2;OK;10:22;
9641;2420;283;;;FINAL;2;OK;14:18;
9645;2421;283;;;FINAL;2;OK;6:22;
9649;2422;275;;;FINAL;2;OK;12:14;
9653;2423;274;;;FINAL;2;OK;20:32;
9657;2424;275;;;FINAL;2;OK;17:35;
9661;2425;275;;;FINAL;2;OK;17:19;
9665;2426;287;;;FINAL;2;OK;19:28;
9669;2427;283;;;FINAL;2;OK;12:21;
9672;2428;79;;;FINAL;1;OK;2:1;
9673;2428;223;;;FINAL;2;OK;1:2;
9674;2428;100;;;PLACEMENT;3;OK;3:2 pd.;
9675;2428;200;;;PLACEMENT;4;OK;2:3 pd.;
9676;2429;79;;;FINAL;1;OK;4:1;
9677;2429;100;;;FINAL;2;OK;1:4;
9678;2429;222;;;PLACEMENT;3;OK;9:6;
9679;2429;155;;;PLACEMENT;4;OK;6:9;
9680;2430;79;;;FINAL;1;OK;6:4;
9681;2430;222;;;FINAL;2;OK;4:6;
9682;2430;248;;;PLACEMENT;3;OK;3:2;
9683;2430;263;;;PLACEMENT;4;OK;2:3;
9684;2431;222;;;FINAL;1;OK;4:3;
9685;2431;79;;;FINAL;2;OK;3:4;
9686;2431;246;;;PLACEMENT;3;OK;4:2;
9687;2431;248;;;PLACEMENT;4;OK;2:4;
9688;2432;222;;;FINAL;1;OK;2:1;
9689;2432;271;;;FINAL;2;OK;1:2;
9690;2432;79;;;PLACEMENT;3;OK;7:4;
9691;2432;77;;;PLACEMENT;4;OK;4:7;
9692;2433;79;;;FINAL;1;OK;2:2 pd. k. 4:3;
9693;2433;222;;;FINAL;2;OK;2:2 pd. k. 3:4;
9694;2433;271;;;PLACEMENT;3;OK;2:1;
9695;2433;248;;;PLACEMENT;4;OK;1:2;
9696;2434;79;;;FINAL;1;OK;3:2 pd.;
9697;2434;222;;;FINAL;2;OK;2:3 pd.;
9698;2434;271;;;PLACEMENT;3;OK;3:0;
9699;2434;86;;;PLACEMENT;4;OK;0:3;
9700;2435;77;;;FINAL;1;OK;5:4;
9701;2435;248;;;FINAL;2;OK;4:5;
9702;2435;155;;;PLACEMENT;3;OK;2:2 k. 4:3;
9703;2435;246;;;PLACEMENT;4;OK;2:2 k. 3:4;
9704;2436;246;;;FINAL;1;OK;2:1;
9705;2436;77;;;FINAL;2;OK;1:2;
9706;2436;79;;;PLACEMENT;3;OK;4:2;
9707;2436;163;;;PLACEMENT;4;OK;2:4;
9708;2437;79;;;FINAL;1;OK;2:1;
9709;2437;77;;;FINAL;2;OK;1:2;
9710;2437;263;;;PLACEMENT;3;OK;7:1;
9711;2437;214;;;PLACEMENT;4;OK;1:7;
9712;2438;79;;;FINAL;1;OK;3:0;
9713;2438;246;;;FINAL;2;OK;0:3;
9714;2438;222;;;PLACEMENT;3;OK;5:1;
9715;2438;77;;;PLACEMENT;4;OK;1:5;
9716;2439;222;;;FINAL;1;OK;5:3;
9717;2439;248;;;FINAL;2;OK;3:5;
9718;2439;200;;;PLACEMENT;3;OK;3:2 pd.;
9719;2439;271;;;PLACEMENT;4;OK;2:3 pd.;
9720;2440;248;;;FINAL;1;OK;3:3 pd. k. 4:2;
9721;2440;222;;;FINAL;2;OK;3:3 pd. k. 2:4;
9722;2440;271;;;PLACEMENT;3;OK;3:0;
9723;2440;223;;;PLACEMENT;4;OK;0:3;
9724;2441;222;;;FINAL;1;OK;2:1 pd.;
9725;2441;263;;;FINAL;2;OK;1:2 pd.;
9726;2441;248;;;PLACEMENT;3;OK;2:1 pd.;
9727;2441;271;;;PLACEMENT;4;OK;1:2 pd.;
9728;2442;271;;;FINAL;1;OK;1:0;
9729;2442;263;;;FINAL;2;OK;0:1;
9732;2443;222;;;FINAL;1;OK;2:1;
9733;2443;248;;;FINAL;2;OK;1:2;
9734;2443;271;;;PLACEMENT;3;OK;3:1;
9735;2443;263;;;PLACEMENT;4;OK;1:3;
9736;2444;222;;;FINAL;1;OK;3:1;
9737;2444;271;;;FINAL;2;OK;1:3;
9738;2444;248;;;PLACEMENT;3;OK;3:2;
9739;2444;246;;;PLACEMENT;4;OK;2:3;
9740;2445;222;;;FINAL;1;OK;4:2;
9741;2445;246;;;FINAL;2;OK;2:4;
9742;2445;209;;;PLACEMENT;3;OK;5:3;
9743;2445;139;;;PLACEMENT;4;OK;3:5;
9744;2446;222;;;FINAL;1;OK;3:1 pd.;
9745;2446;248;;;FINAL;2;OK;1:3 pd.;
9746;2446;271;;;PLACEMENT;3;OK;3:1;
9747;2446;206;;;PLACEMENT;4;OK;1:3;
9748;2447;271;;;FINAL;1;OK;3:1;
9749;2447;248;;;FINAL;2;OK;1:3;
9750;2447;222;;;PLACEMENT;3;OK;8:4;
9751;2447;246;;;PLACEMENT;4;OK;4:8;
9752;2448;222;;;FINAL;1;OK;7:3;
9753;2448;248;;;FINAL;2;OK;3:7;
9754;2448;163;;;PLACEMENT;3;OK;5:2;
9755;2448;253;;;PLACEMENT;4;OK;2:5;
9756;2449;246;;;FINAL;1;OK;3:2 pd.;
9757;2449;222;;;FINAL;2;OK;2:3 pd.;
9758;2449;248;;;PLACEMENT;3;OK;1:0;
9759;2449;163;;;PLACEMENT;4;OK;0:1;
9760;2450;246;;;FINAL;1;OK;4:2;
9761;2450;248;;;FINAL;2;OK;2:4;
9762;2450;222;;;PLACEMENT;3;OK;4:1;
9763;2450;263;;;PLACEMENT;4;OK;1:4;
9764;2451;222;;;FINAL;1;OK;5:3;
9765;2451;246;;;FINAL;2;OK;3:5;
9766;2451;206;;;PLACEMENT;3;OK;5:5 k. 6:5;
9767;2451;214;;;PLACEMENT;4;OK;5:5 k. 5:6;
9768;2452;222;;;FINAL;1;OK;4:0;
9769;2452;246;;;FINAL;2;OK;0:4;
9770;2452;248;;;PLACEMENT;3;OK;2:2 k. 3:2;
9771;2452;263;;;PLACEMENT;4;OK;2:2 k. 2:3;
9772;2453;222;;;FINAL;1;OK;3:3 pd. k. 4:1;
9773;2453;246;;;FINAL;2;OK;3:3 pd. k. 1:4;
9774;2453;263;;;PLACEMENT;3;OK;2:1;
9775;2453;269;;;PLACEMENT;4;OK;1:2;
9776;2454;222;;;FINAL;1;OK;5:1;
9777;2454;263;;;FINAL;2;OK;1:5;
9778;2454;246;;;PLACEMENT;3;OK;12:0;
9779;2454;269;;;PLACEMENT;4;OK;0:12;
9780;2455;246;;;FINAL;1;OK;1:1 k. 4:2;
9781;2455;222;;;FINAL;2;OK;1:1 k. 2:4;
9782;2455;87;;;PLACEMENT;3;OK;3:2;
9783;2455;77;;;PLACEMENT;4;OK;2:3;
9784;2456;222;;;FINAL;1;OK;3:0;
9785;2456;79;;;FINAL;2;OK;0:3;
9786;2456;77;;;PLACEMENT;3;OK;3:1;
9787;2456;246;;;PLACEMENT;4;OK;1:3;
9788;2457;79;;;FINAL;1;OK;7:3;
9789;2457;86;;;FINAL;2;OK;3:7;
9790;2457;77;;;PLACEMENT;3;OK;3:1;
9791;2457;90;;;PLACEMENT;4;OK;1:3;
9792;2458;79;;;FINAL;1;OK;5:3 pd.;
9793;2458;271;;;FINAL;2;OK;3:5 pd.;
9794;2458;206;;;PLACEMENT;3;OK;0:0 k. 4:3;
9795;2458;77;;;PLACEMENT;4;OK;0:0 k. 3:4;
9796;2459;79;;;FINAL;1;OK;4:0;
9797;2459;155;;;FINAL;2;OK;0:4;
9798;2459;77;;;PLACEMENT;3;OK;5:4 pd.;
9799;2459;269;;;PLACEMENT;4;OK;4:5 pd.;
9800;2460;79;;;FINAL;1;OK;3:2;
9801;2460;77;;;FINAL;2;OK;2:3;
9802;2460;263;;;PLACEMENT;3;OK;5:4 pd.;
9803;2460;87;;;PLACEMENT;4;OK;4:5 pd.;
9804;2461;79;;;FINAL;1;OK;7:1;
9805;2461;155;;;FINAL;2;OK;1:7;
9806;2461;250;;;PLACEMENT;3;OK;4:2;
9807;2461;209;;;PLACEMENT;4;OK;2:4;
9808;2462;222;;;FINAL;1;OK;2:1;
9809;2462;79;;;FINAL;2;OK;1:2;
9810;2462;87;;;PLACEMENT;3;OK;5:3 pd.;
9811;2462;155;;;PLACEMENT;4;OK;3:5 pd.;
9812;2463;79;;;FINAL;1;OK;2:1;
9813;2463;248;;;FINAL;2;OK;1:2;
9814;2463;77;;;PLACEMENT;3;OK;4:2;
9815;2463;155;;;PLACEMENT;4;OK;2:4;
9816;2464;79;;;FINAL;1;OK;3:3 k. 4:2;
9817;2464;248;;;FINAL;2;OK;3:3 k. 2:4;
9818;2464;155;;;PLACEMENT;3;OK;6:2;
9819;2464;87;;;PLACEMENT;4;OK;2:6;
9820;2465;79;;;FINAL;1;OK;7:2;
9821;2465;86;;;FINAL;2;OK;2:7;
9822;2465;155;;;PLACEMENT;3;OK;10:4;
9823;2465;112;;;PLACEMENT;4;OK;4:10;
9824;2466;79;;;FINAL;1;OK;4:3;
9825;2466;155;;;FINAL;2;OK;3:4;
9826;2466;86;;;PLACEMENT;3;OK;1:0;
9827;2466;87;;;PLACEMENT;4;OK;0:1;
9828;2467;79;;;FINAL;1;OK;4:2;
9829;2467;209;;;FINAL;2;OK;2:4;
9830;2467;90;;;PLACEMENT;3;OK;6:1;
9831;2467;117;;;PLACEMENT;4;OK;1:6;
9836;2469;79;;;FINAL;1;OK;4:1;
9837;2469;86;;;FINAL;2;OK;1:4;
9840;2470;77;;;FINAL;1;OK;6:2;
9841;2470;209;;;FINAL;2;OK;2:6;
9842;2470;79;;;PLACEMENT;3;OK;3:0;
9843;2470;271;;;PLACEMENT;4;OK;0:3;
9844;2471;79;;;FINAL;1;OK;8:1;
9845;2471;100;;;FINAL;2;OK;1:8;
9846;2471;197;;;PLACEMENT;3;OK;7:6;
9847;2471;271;;;PLACEMENT;4;OK;6:7;
9848;2472;79;;;FINAL;1;OK;3:0;
9849;2472;90;;;FINAL;2;OK;0:3;
9850;2472;271;;;PLACEMENT;3;OK;4:3;
9851;2472;100;;;PLACEMENT;4;OK;3:4;
9852;2473;79;;;FINAL;1;OK;5:2;
9853;2473;90;;;FINAL;2;OK;2:5;
9854;2473;100;;;PLACEMENT;3;OK;5:1;
9855;2473;77;;;PLACEMENT;4;OK;1:5;
9856;2474;79;;;FINAL;1;OK;9:2;
9857;2474;214;;;FINAL;2;OK;2:9;
9858;2474;90;;;PLACEMENT;3;OK;6:3;
9859;2474;88;;;PLACEMENT;4;OK;3:6;
9860;2475;79;;;FINAL;1;OK;5:2;
9861;2475;246;;;FINAL;2;OK;2:5;
9862;2475;90;;;PLACEMENT;3;OK;2:2 pd. k. 5:4;
9863;2475;88;;;PLACEMENT;4;OK;2:2 pd. k. 4:5;
9864;2476;79;;;FINAL;1;OK;6:2;
9865;2476;88;;;FINAL;2;OK;2:6;
9866;2476;222;;;PLACEMENT;3;OK;6:3;
9867;2476;157;;;PLACEMENT;4;OK;3:6;
9868;2477;246;;;FINAL;1;OK;9:3;
9869;2477;214;;;FINAL;2;OK;3:9;
9870;2477;77;;;PLACEMENT;3;OK;4:2;
9871;2477;79;;;PLACEMENT;4;OK;2:4;
9872;2478;79;;;FINAL;1;OK;6:5;
9873;2478;246;;;FINAL;2;OK;5:6;
9874;2478;90;;;PLACEMENT;3;OK;5:3;
9875;2478;185;;;PLACEMENT;4;OK;3:5;
9876;2479;79;;;FINAL;1;OK;8:2;
9877;2479;222;;;FINAL;2;OK;2:8;
9878;2479;246;;;PLACEMENT;3;OK;7:4;
9879;2479;214;;;PLACEMENT;4;OK;4:7;
9880;2480;79;;;FINAL;1;OK;6:4;
9881;2480;222;;;FINAL;2;OK;4:6;
9882;2480;246;;;PLACEMENT;3;OK;5:1;
9883;2480;271;;;PLACEMENT;4;OK;1:5;
9884;2481;214;;;FINAL;1;OK;3:3 pd. k. 1:0;
9885;2481;246;;;FINAL;2;OK;3:3 pd. k. 0:1;
9886;2481;79;;;PLACEMENT;3;OK;11:2;
9887;2481;157;;;PLACEMENT;4;OK;2:11;
9888;2482;79;;;FINAL;1;OK;4:1;
9889;2482;90;;;FINAL;2;OK;1:4;
9890;2482;214;;;PLACEMENT;3;OK;6:4;
9891;2482;246;;;PLACEMENT;4;OK;4:6;
9892;2483;79;;;FINAL;1;OK;8:2;
9893;2483;97;;;FINAL;2;OK;2:8;
9894;2483;90;;;PLACEMENT;3;OK;2:2 pd. k. 1:0;
9895;2483;214;;;PLACEMENT;4;OK;2:2 pd. k. 0:1;
9896;2484;79;;;FINAL;1;OK;5:3;
9897;2484;271;;;FINAL;2;OK;3:5;
9898;2484;246;;;PLACEMENT;3;OK;5:4;
9899;2484;222;;;PLACEMENT;4;OK;4:5;
9900;2485;79;;;FINAL;1;OK;10:5;
9901;2485;259;;;FINAL;2;OK;5:10;
9902;2485;246;;;PLACEMENT;3;OK;14:7;
9903;2485;90;;;PLACEMENT;4;OK;7:14;
9904;2486;248;;;FINAL;1;OK;12:8;
9905;2486;79;;;FINAL;2;OK;8:12;
9906;2486;246;;;PLACEMENT;3;OK;3:2;
9907;2486;124;;;PLACEMENT;4;OK;2:3;
9908;2487;248;;;FINAL;1;OK;5:1;
9909;2487;222;;;FINAL;2;OK;1:5;
9910;2487;79;;;PLACEMENT;3;OK;7:7 pd. k. 1:0;
9911;2487;286;;;PLACEMENT;4;OK;7:7 pd. k. 0:1;
9912;2488;246;;;FINAL;1;OK;5:3;
9913;2488;286;;;FINAL;2;OK;3:5;
9914;2488;248;;;PLACEMENT;3;OK;5:2;
9915;2488;271;;;PLACEMENT;4;OK;2:5;
9916;2489;79;;;FINAL;1;OK;6:0;
9917;2489;286;;;FINAL;2;OK;0:6;
9918;2489;155;;;PLACEMENT;3;OK;5:3;
9919;2489;271;;;PLACEMENT;4;OK;3:5;
9920;2490;246;;;FINAL;1;OK;6:4;
9921;2490;271;;;FINAL;2;OK;4:6;
9922;2490;248;;;PLACEMENT;3;OK;5:4;
9923;2490;157;;;PLACEMENT;4;OK;4:5;
9924;2491;248;;;FINAL;1;OK;5:2;
9925;2491;157;;;FINAL;2;OK;2:5;
9926;2491;259;;;PLACEMENT;3;OK;9:7;
9927;2491;58;;;PLACEMENT;4;OK;7:9;
9928;2492;79;;;FINAL;1;OK;6:4;
9929;2492;271;;;FINAL;2;OK;4:6;
9930;2492;155;;;PLACEMENT;3;OK;6:1;
9931;2492;202;;;PLACEMENT;4;OK;1:6;
9932;2493;79;;;FINAL;1;OK;4:3;
9933;2493;202;;;FINAL;2;OK;3:4;
9934;2493;246;;;PLACEMENT;3;OK;3:2;
9935;2493;58;;;PLACEMENT;4;OK;2:3;
9936;2494;246;;;FINAL;1;OK;3:2;
9937;2494;222;;;FINAL;2;OK;2:3;
9938;2494;271;;;PLACEMENT;3;OK;11:4;
9939;2494;241;;;PLACEMENT;4;OK;4:11;
9940;2495;222;;;FINAL;1;OK;6:2;
9941;2495;246;;;FINAL;2;OK;2:6;
9942;2495;214;;;PLACEMENT;3;OK;8:7;
9943;2495;271;;;PLACEMENT;4;OK;7:8;
9944;2496;246;;;FINAL;1;OK;4:3;
9945;2496;222;;;FINAL;2;OK;3:4;
9946;2496;271;;;PLACEMENT;3;OK;5:4;
9947;2496;241;;;PLACEMENT;4;OK;4:5;
9948;2497;246;;;FINAL;1;OK;2:1;
9949;2497;222;;;FINAL;2;OK;1:2;
9950;2497;214;;;PLACEMENT;3;OK;9:6;
9951;2497;271;;;PLACEMENT;4;OK;6:9;
9952;2498;246;;;FINAL;1;OK;6:3;
9953;2498;214;;;FINAL;2;OK;3:6;
9954;2498;222;;;PLACEMENT;3;OK;6:3;
9955;2498;241;;;PLACEMENT;4;OK;3:6;
9956;2499;246;;;FINAL;1;OK;8:3;
9957;2499;222;;;FINAL;2;OK;3:8;
9958;2499;271;;;PLACEMENT;3;OK;9:9 pd. k. 4:3;
9959;2499;214;;;PLACEMENT;4;OK;9:9 pd. k. 3:4;
9960;2500;259;;;FINAL;1;OK;4:3;
9961;2500;248;;;FINAL;2;OK;3:4;
9962;2500;246;;;PLACEMENT;3;OK;5:4;
9963;2500;263;;;PLACEMENT;4;OK;4:5;
9964;2501;246;;;FINAL;1;OK;9:8;
9965;2501;214;;;FINAL;2;OK;8:9;
9966;2501;271;;;PLACEMENT;3;OK;6:4;
9967;2501;259;;;PLACEMENT;4;OK;4:6;
9968;2502;263;;;FINAL;1;OK;3:0;
9969;2502;214;;;FINAL;2;OK;0:3;
9970;2502;246;;;PLACEMENT;3;OK;2:1;
9971;2502;259;;;PLACEMENT;4;OK;1:2;
9972;2503;222;;;FINAL;1;OK;2:0;
9973;2503;259;;;FINAL;2;OK;0:2;
9974;2503;139;;;PLACEMENT;3;OK;4:3;
9975;2503;243;;;PLACEMENT;4;OK;3:4;
9976;2504;222;;;FINAL;1;OK;6:4;
9977;2504;259;;;FINAL;2;OK;4:6;
9978;2504;246;;;PLACEMENT;3;OK;7:5;
9979;2504;269;;;PLACEMENT;4;OK;5:7;
9980;2505;248;;;FINAL;1;OK;6:4;
9981;2505;246;;;FINAL;2;OK;4:6;
9982;2505;271;;;PLACEMENT;3;OK;5:4;
9983;2505;222;;;PLACEMENT;4;OK;4:5;
9984;2506;248;;;FINAL;1;OK;4:2;
9985;2506;246;;;FINAL;2;OK;2:4;
9986;2506;259;;;PLACEMENT;3;OK;5:4;
9987;2506;271;;;PLACEMENT;4;OK;4:5;
9988;2507;222;;;FINAL;1;OK;8:6;
9989;2507;259;;;FINAL;2;OK;6:8;
9990;2507;248;;;PLACEMENT;3;OK;7:4;
9991;2507;220;;;PLACEMENT;4;OK;4:7;
9992;2508;246;;;FINAL;1;OK;6:3;
9993;2508;271;;;FINAL;2;OK;3:6;
9994;2508;248;;;PLACEMENT;3;OK;8:0;
9995;2508;269;;;PLACEMENT;4;OK;0:8;
9996;2509;222;;;FINAL;1;OK;2:1;
9997;2509;259;;;FINAL;2;OK;1:2;
9998;2509;246;;;PLACEMENT;3;OK;6:6 k. 2:0;
9999;2509;197;;;PLACEMENT;4;OK;6:6 k. 0:2;
10000;2510;197;;;FINAL;1;OK;4:3;
10001;2510;259;;;FINAL;2;OK;3:4;
10002;2510;223;;;PLACEMENT;3;OK;1:0;
10003;2510;209;;;PLACEMENT;4;OK;0:1;
10004;2511;248;;;FINAL;1;OK;2:0;
10005;2511;222;;;FINAL;2;OK;0:2;
10006;2511;259;;;PLACEMENT;3;OK;6:3;
10007;2511;197;;;PLACEMENT;4;OK;3:6;
10008;2512;248;;;FINAL;1;OK;3:2;
10009;2512;222;;;FINAL;2;OK;2:3;
10010;2512;259;;;PLACEMENT;3;OK;6:5;
10011;2512;197;;;PLACEMENT;4;OK;5:6;
10012;2513;248;;;FINAL;1;OK;5:4 pd.;
10013;2513;79;;;FINAL;2;OK;4:5 pd.;
10014;2513;259;;;PLACEMENT;3;OK;4:4 pd. k. 1:0;
10015;2513;194;;;PLACEMENT;4;OK;4:4 pd. k. 0:1;
10016;2514;248;;;FINAL;1;OK;7:4;
10017;2514;79;;;FINAL;2;OK;4:7;
10018;2514;194;;;PLACEMENT;3;OK;8:7 pd.;
10019;2514;51;;;PLACEMENT;4;OK;7:8 pd.;
10020;2515;155;;;FINAL;1;OK;4:3;
10021;2515;248;;;FINAL;2;OK;3:4;
10022;2515;194;;;PLACEMENT;3;OK;8:7;
10023;2515;259;;;PLACEMENT;4;OK;7:8;
10024;2516;79;;;FINAL;1;OK;3:2 pd.;
10025;2516;248;;;FINAL;2;OK;2:3 pd.;
10026;2516;246;;;PLACEMENT;3;OK;3:0;
10027;2516;155;;;PLACEMENT;4;OK;0:3;
10028;2517;248;;;FINAL;1;OK;5:2;
10029;2517;286;;;FINAL;2;OK;2:5;
10030;2517;155;;;PLACEMENT;3;OK;2:2 pd. k. 3:2;
10031;2517;26;;;PLACEMENT;4;OK;2:2 pd. k. 2:3;
10032;2518;79;;;FINAL;1;OK;6:2;
10033;2518;155;;;FINAL;2;OK;2:6;
10034;2518;248;;;PLACEMENT;3;OK;4:3;
10035;2518;286;;;PLACEMENT;4;OK;3:4;
10036;2519;79;;;FINAL;1;OK;2:0;
10037;2519;246;;;FINAL;2;OK;0:2;
10038;2519;155;;;PLACEMENT;3;OK;4:2;
10039;2519;248;;;PLACEMENT;4;OK;2:4;
10040;2520;155;;;FINAL;1;OK;4:2;
10041;2520;248;;;FINAL;2;OK;2:4;
10042;2520;79;;;PLACEMENT;3;OK;5:3;
10043;2520;26;;;PLACEMENT;4;OK;3:5;
10044;2521;155;;;FINAL;1;OK;6:3;
10045;2521;222;;;FINAL;2;OK;3:6;
10046;2521;194;;;PLACEMENT;3;OK;2:1 pd.;
10047;2521;248;;;PLACEMENT;4;OK;1:2 pd.;
10048;2522;248;;;FINAL;1;OK;3:2;
10049;2522;155;;;FINAL;2;OK;2:3;
10050;2522;58;;;PLACEMENT;3;OK;7:4;
10051;2522;246;;;PLACEMENT;4;OK;4:7;
10052;2523;155;;;FINAL;1;OK;2:1;
10053;2523;79;;;FINAL;2;OK;1:2;
10054;2523;87;;;PLACEMENT;3;OK;4:1;
10055;2523;194;;;PLACEMENT;4;OK;1:4;
10156;2549;271;;;FINAL;1;OK;5:4;
10157;2549;222;;;FINAL;2;OK;4:5;
10158;2549;202;;;PLACEMENT;3;OK;6:5;
10159;2549;246;;;PLACEMENT;4;OK;5:6;
10180;2555;222;;;FINAL;1;OK;3:2;
10181;2555;246;;;FINAL;2;OK;2:3;
10182;2555;245;;;PLACEMENT;3;OK;2:1;
10183;2555;209;;;PLACEMENT;4;OK;1:2;
10196;2559;79;;;FINAL;1;OK;1:0;
10197;2559;87;;;FINAL;2;OK;0:1;
10198;2559;90;;;PLACEMENT;3;OK;0:0 k. 2:1;
10199;2559;86;;;PLACEMENT;4;OK;0:0 k. 1:2;
10200;2560;79;;;FINAL;1;OK;3:1;
10201;2560;222;;;FINAL;2;OK;1:3;
10202;2560;87;;;PLACEMENT;3;OK;10:3;
10203;2560;77;;;PLACEMENT;4;OK;3:10;
10204;2561;87;;;FINAL;1;OK;2:1;
10205;2561;79;;;FINAL;2;OK;1:2;
10206;2561;222;;;PLACEMENT;3;OK;5:1;
10207;2561;246;;;PLACEMENT;4;OK;1:5;
10208;2562;246;;;FINAL;1;OK;1:1 k. 3:2;
10209;2562;87;;;FINAL;2;OK;1:1 k. 2:3;
10210;2562;79;;;PLACEMENT;3;OK;3:2;
10211;2562;78;;;PLACEMENT;4;OK;2:3;
10212;2563;77;;;FINAL;1;OK;2:1 pd.;
10213;2563;86;;;FINAL;2;OK;1:2 pd.;
10214;2563;90;;;PLACEMENT;3;OK;1:0;
10215;2563;79;;;PLACEMENT;4;OK;0:1;
10216;2564;91;;;FINAL;1;OK;4:0;
10217;2564;90;;;FINAL;2;OK;0:4;
10218;2564;79;;;PLACEMENT;3;OK;4:1;
10219;2564;248;;;PLACEMENT;4;OK;1:4;
10220;2565;86;;;FINAL;1;OK;3:3 k. 3:1;
10221;2565;78;;;FINAL;2;OK;3:3 k. 1:3;
10222;2565;77;;;PLACEMENT;3;OK;6:6 k. 6:5;
10223;2565;248;;;PLACEMENT;4;OK;6:6 k. 5:6;
10224;2566;86;;;FINAL;1;OK;2:1;
10225;2566;79;;;FINAL;2;OK;1:2;
10226;2566;91;;;PLACEMENT;3;OK;2:0;
10227;2566;77;;;PLACEMENT;4;OK;0:2;
10228;2567;79;;;FINAL;1;OK;2:1;
10229;2567;77;;;FINAL;2;OK;1:2;
10230;2567;86;;;PLACEMENT;3;OK;4:3;
10231;2567;274;;;PLACEMENT;4;OK;3:4;
10236;2569;87;;;FINAL;1;OK;1:0;
10237;2569;77;;;FINAL;2;OK;0:1;
10238;2569;86;;;PLACEMENT;3;OK;6:4;
10239;2569;88;;;PLACEMENT;4;OK;4:6;
10240;2570;86;;;FINAL;1;OK;8:2;
10241;2570;87;;;FINAL;2;OK;2:8;
10242;2570;77;;;PLACEMENT;3;OK;8:4;
10243;2570;248;;;PLACEMENT;4;OK;4:8;
10244;2571;86;;;FINAL;1;OK;4:0;
10245;2571;87;;;FINAL;2;OK;0:4;
10246;2571;77;;;PLACEMENT;3;OK;7:1;
10247;2571;200;;;PLACEMENT;4;OK;1:7;
10248;2572;77;;;FINAL;1;OK;3:2 pd.;
10249;2572;79;;;FINAL;2;OK;2:3 pd.;
10250;2572;87;;;PLACEMENT;3;OK;11:1;
10251;2572;55;;;PLACEMENT;4;OK;1:11;
10252;2573;87;;;FINAL;1;OK;6:1;
10253;2573;90;;;FINAL;2;OK;1:6;
10254;2573;86;;;PLACEMENT;3;OK;2:0 w.o.;
10255;2573;229;;;PLACEMENT;4;OK;0:2 w.o.;
10256;2574;248;;;FINAL;1;OK;9:2;
10257;2574;2;;Andy (region);FINAL;2;OK;2:9;ARG ×?, CHI ×? | nie wiadomo, czy grała zamiast reprezentacji Argentyny, czy obok niej
10258;2574;91;;;PLACEMENT;3;OK;10:3;
10259;2574;79;;;PLACEMENT;4;OK;3:10;
10260;2575;229;;;FINAL;1;OK;4:0;
10261;2575;215;;;FINAL;2;OK;0:4;
10262;2575;86;;;PLACEMENT;3;OK;6:4;
10263;2575;248;;;PLACEMENT;4;OK;4:6;
10264;2576;86;;;FINAL;1;OK;3:2;
10265;2576;91;;;FINAL;2;OK;2:3;
10266;2576;209;;;PLACEMENT;3;OK;4:3;
10267;2576;77;;;PLACEMENT;4;OK;3:4;
10268;2577;79;;;FINAL;1;OK;4:2;
10269;2577;77;;;FINAL;2;OK;2:4;
10270;2577;86;;;PLACEMENT;3;OK;3:0;
10271;2577;87;;;PLACEMENT;4;OK;0:3;
10272;2578;86;;;FINAL;1;OK;12:0;
10273;2578;95;;;FINAL;2;OK;0:12;
10274;2578;91;;;PLACEMENT;3;OK;3:0;
10275;2578;229;;;PLACEMENT;4;OK;0:3;
10278;2579;208;;;PLACEMENT;3;OK;4:1;
10279;2579;156;;;PLACEMENT;4;OK;1:4;
10288;2582;256;;;FINAL;1;OK;2:1;
10289;2582;45;;;FINAL;2;OK;1:2;
10292;2583;248;;;FINAL;1;OK;5:0;
10293;2583;222;;;FINAL;2;OK;0:5;
10296;2584;202;;;FINAL;1;OK;4:0;
10297;2584;209;;;FINAL;2;OK;0:4;
10298;2584;248;;;PLACEMENT;3;OK;12:3;
10299;2584;263;;;PLACEMENT;4;OK;3:12;
10300;2585;248;;;FINAL;1;OK;3:1;
10301;2585;229;;;FINAL;2;OK;1:3;
10302;2585;209;;;PLACEMENT;3;OK;4:3;
10303;2585;200;;;PLACEMENT;4;OK;3:4;
10304;2586;248;;;FINAL;1;OK;3:3 pd. k. 3:2;
10305;2586;209;;;FINAL;2;OK;3:3 pd. k. 2:3;
10306;2586;202;;;PLACEMENT;3;OK;2:1;
10307;2586;200;;;PLACEMENT;4;OK;1:2;
10308;2587;248;;;FINAL;1;OK;5:2;
10309;2587;200;;;FINAL;2;OK;2:5;
10310;2587;209;;;PLACEMENT;3;OK;4:4 pd. k. 2:1;
10311;2587;202;;;PLACEMENT;4;OK;4:4 pd. k. 1:2;
10312;2588;200;;;FINAL;1;OK;4:1;
10313;2588;209;;;FINAL;2;OK;1:4;
10314;2588;248;;;PLACEMENT;3;OK;4:1;
10315;2588;229;;;PLACEMENT;4;OK;1:4;
10316;2589;202;;;FINAL;1;OK;2:1;
10317;2589;200;;;FINAL;2;OK;1:2;
10318;2589;229;;;PLACEMENT;3;OK;2:1;
10319;2589;248;;;PLACEMENT;4;OK;1:2;
10320;2590;248;;;FINAL;1;OK;5:4 pd.;
10321;2590;271;;;FINAL;2;OK;4:5 pd.;
10324;2591;200;;;FINAL;1;OK;4:2;
10325;2591;209;;;FINAL;2;OK;2:4;
10332;2593;248;;;FINAL;1;OK;2:0;
10333;2593;229;;;FINAL;2;OK;0:2;
10342;2595;209;;;PLACEMENT;3;OK;1:0;
10343;2595;229;;;PLACEMENT;4;OK;0:1;
10356;2599;229;;;FINAL;1;OK;4:2;
10357;2599;200;;;FINAL;2;OK;2:4;
10358;2599;214;;;PLACEMENT;3;OK;5:3;
10359;2599;239;;;PLACEMENT;4;OK;3:5;
10389;2608;199;;;FINAL;1;OK;5:4;
10390;2608;241;;;FINAL;2;OK;4:5;
10402;2612;228;;;FINAL;1;OK;6:4;
10403;2612;208;;;FINAL;2;OK;4:6;
10454;2626;260;;;FINAL;1;OK;9:3;
10455;2626;273;;;FINAL;2;OK;3:9;
10456;2626;213;;;PLACEMENT;3;OK;4:1;
10457;2626;243;;;PLACEMENT;4;OK;1:4;
10458;2627;273;;;FINAL;1;OK;5:4 pd.;
10459;2627;260;;;FINAL;2;OK;4:5 pd.;
10460;2627;213;;;PLACEMENT;3;OK;6:2;
10461;2627;243;;;PLACEMENT;4;OK;2:6;
10462;2628;260;;;FINAL;1;OK;7:2;
10463;2628;213;;;FINAL;2;OK;2:7;
10464;2628;273;;;PLACEMENT;3;OK;11:3;
10465;2628;243;;;PLACEMENT;4;OK;3:11;
10466;2629;273;;;FINAL;1;OK;12:2;
10467;2629;213;;;FINAL;2;OK;2:12;
10468;2629;260;;;PLACEMENT;3;OK;6:0;
10469;2629;243;;;PLACEMENT;4;OK;0:6;
10470;2630;273;;;FINAL;1;OK;4:3;
10471;2630;260;;;FINAL;2;OK;3:4;
10472;2630;213;;;PLACEMENT;3;OK;8:0;
10473;2630;243;;;PLACEMENT;4;OK;0:8;
10474;2631;260;;;FINAL;1;OK;8:0;
10475;2631;248;;;FINAL;2;OK;0:8;
10476;2631;243;;;PLACEMENT;3;OK;5:3;
10477;2631;213;;;PLACEMENT;4;OK;3:5;
10478;2632;260;;;FINAL;1;OK;6:4;
10479;2632;248;;;FINAL;2;OK;4:6;
10480;2632;213;;;PLACEMENT;3;OK;3:2;
10481;2632;163;;;PLACEMENT;4;OK;2:3;
10482;2633;260;;;FINAL;1;OK;10:5;
10483;2633;248;;;FINAL;2;OK;5:10;
10484;2633;213;;;PLACEMENT;3;OK;9:3;
10485;2633;163;;;PLACEMENT;4;OK;3:9;
10486;2634;248;;;FINAL;1;OK;5:0;
10487;2634;213;;;FINAL;2;OK;0:5;
10488;2634;260;;;PLACEMENT;3;OK;9:1;
10489;2634;243;;;PLACEMENT;4;OK;1:9;
10490;2635;248;;;FINAL;1;OK;6:1;
10491;2635;260;;;FINAL;2;OK;1:6;
10492;2635;213;;;PLACEMENT;3;OK;3:2;
10493;2635;163;;;PLACEMENT;4;OK;2:3;
10494;2636;260;;;FINAL;1;OK;5:4;
10495;2636;248;;;FINAL;2;OK;4:5;
10496;2636;163;;;PLACEMENT;3;OK;4:1;
10497;2636;213;;;PLACEMENT;4;OK;1:4;
10498;2637;213;;;FINAL;1;OK;5:4 pd.;
10499;2637;260;;;FINAL;2;OK;4:5 pd.;
10500;2637;248;;;PLACEMENT;3;OK;5:2;
10501;2637;163;;;PLACEMENT;4;OK;2:5;
10502;2638;260;;;FINAL;1;OK;5:2;
10503;2638;248;;;FINAL;2;OK;2:5;
10504;2638;163;;;PLACEMENT;3;OK;5:3;
10505;2638;213;;;PLACEMENT;4;OK;3:5;
10506;2639;248;;;FINAL;1;OK;3:2;
10507;2639;260;;;FINAL;2;OK;2:3;
10508;2639;213;;;PLACEMENT;3;OK;7:4;
10509;2639;163;;;PLACEMENT;4;OK;4:7;
10510;2640;248;;;FINAL;1;OK;3:1;
10511;2640;260;;;FINAL;2;OK;1:3;
10512;2640;213;;;PLACEMENT;3;OK;5:4 pd.;
10513;2640;163;;;PLACEMENT;4;OK;4:5 pd.;
10514;2641;248;;;FINAL;1;OK;6:1;
10515;2641;260;;;FINAL;2;OK;1:6;
10516;2641;213;;;PLACEMENT;3;OK;8:3;
10517;2641;163;;;PLACEMENT;4;OK;3:8;
10518;2642;260;;;FINAL;1;OK;6:1;
10519;2642;248;;;FINAL;2;OK;1:6;
10520;2642;213;;;PLACEMENT;3;OK;7:3;
10521;2642;163;;;PLACEMENT;4;OK;3:7;
10522;2643;260;;;FINAL;1;OK;6:5 pd.;
10523;2643;248;;;FINAL;2;OK;5:6 pd.;
10524;2643;213;;;PLACEMENT;3;OK;4:3 pd.;
10525;2643;163;;;PLACEMENT;4;OK;3:4 pd.;
10526;2644;248;;;FINAL;1;OK;6:1;
10527;2644;213;;;FINAL;2;OK;1:6;
10528;2644;260;;;PLACEMENT;3;OK;14:3;
10529;2644;163;;;PLACEMENT;4;OK;3:14;
10530;2645;260;;;FINAL;1;OK;5:4;
10531;2645;248;;;FINAL;2;OK;4:5;
10532;2645;163;;;PLACEMENT;3;OK;10:5;
10533;2645;213;;;PLACEMENT;4;OK;5:10;
10534;2646;248;;;FINAL;1;OK;4:3;
10535;2646;260;;;FINAL;2;OK;3:4;
10536;2646;163;;;PLACEMENT;3;OK;6:3;
10537;2646;213;;;PLACEMENT;4;OK;3:6;
10538;2647;248;;;FINAL;1;OK;3:2;
10539;2647;260;;;FINAL;2;OK;2:3;
10540;2647;163;;;PLACEMENT;3;OK;5:3;
10541;2647;213;;;PLACEMENT;4;OK;3:5;
10542;2648;248;;;FINAL;1;OK;5:3;
10543;2648;260;;;FINAL;2;OK;3:5;
10544;2648;163;;;PLACEMENT;3;OK;8:6;
10545;2648;213;;;PLACEMENT;4;OK;6:8;
10546;2649;248;;;FINAL;1;OK;6:1;
10547;2649;213;;;FINAL;2;OK;1:6;
10548;2649;260;;;PLACEMENT;3;OK;4:0;
10549;2649;163;;;PLACEMENT;4;OK;0:4;
10550;2650;260;;;FINAL;1;OK;4:3;
10551;2650;248;;;FINAL;2;OK;3:4;
10552;2650;213;;;PLACEMENT;3;OK;11:1;
10553;2650;243;;;PLACEMENT;4;OK;1:11;
10554;2651;248;;;FINAL;1;OK;5:4;
10555;2651;260;;;FINAL;2;OK;4:5;
10556;2651;213;;;PLACEMENT;3;OK;8:4;
10557;2651;163;;;PLACEMENT;4;OK;4:8;
10558;2652;248;;;FINAL;1;OK;6:5 pd.;
10559;2652;260;;;FINAL;2;OK;5:6 pd.;
10560;2652;213;;;PLACEMENT;3;OK;8:2;
10561;2652;163;;;PLACEMENT;4;OK;2:8;
10562;2653;260;;;FINAL;1;OK;3:1;
10563;2653;213;;;FINAL;2;OK;1:3;
10564;2653;243;;;PLACEMENT;3;OK;5:1;
10565;2653;163;;;PLACEMENT;4;OK;1:5;
10566;2654;260;;;FINAL;1;OK;5:3;
10567;2654;213;;;FINAL;2;OK;3:5;
10568;2654;243;;;PLACEMENT;3;OK;12:1;
10569;2654;100;;;PLACEMENT;4;OK;1:12;
10570;2655;260;;;FINAL;1;OK;9:1;
10571;2655;213;;;FINAL;2;OK;1:9;
10572;2655;243;;;PLACEMENT;3;OK;8:3;
10573;2655;100;;;PLACEMENT;4;OK;3:8;
10574;2656;260;;;FINAL;1;OK;7:0;
10575;2656;248;;;FINAL;2;OK;0:7;
10576;2656;213;;;PLACEMENT;3;OK;8:1;
10577;2656;243;;;PLACEMENT;4;OK;1:8;
10578;2657;260;;;FINAL;1;OK;3:1;
10579;2657;248;;;FINAL;2;OK;1:3;
10580;2657;243;;;PLACEMENT;3;OK;2:1;
10581;2657;213;;;PLACEMENT;4;OK;1:2;
10582;2658;260;;;FINAL;1;OK;3:2;
10583;2658;248;;;FINAL;2;OK;2:3;
10584;2658;243;;;PLACEMENT;3;OK;?:? k. 4:3;
10585;2658;95;;;PLACEMENT;4;OK;?:? k. 3:4;
10586;2659;260;;;FINAL;1;OK;5:2;
10587;2659;248;;;FINAL;2;OK;2:5;
10588;2659;213;;;PLACEMENT;3;OK;5:3;
10589;2659;243;;;PLACEMENT;4;OK;3:5;
10590;2660;260;;;FINAL;1;OK;3:2 pd.;
10591;2660;248;;;FINAL;2;OK;2:3 pd.;
10592;2660;243;;;PLACEMENT;3;OK;3:2;
10593;2660;95;;;PLACEMENT;4;OK;2:3;
10594;2661;260;;;FINAL;1;OK;5:3;
10595;2661;248;;;FINAL;2;OK;3:5;
10596;2661;213;;;PLACEMENT;3;OK;4:1;
10597;2661;95;;;PLACEMENT;4;OK;1:4;
10598;2662;248;;;FINAL;1;OK;3:1;
10599;2662;260;;;FINAL;2;OK;1:3;
10600;2662;213;;;PLACEMENT;3;OK;3:2 pd.;
10601;2662;243;;;PLACEMENT;4;OK;2:3 pd.;
10602;2663;260;;;FINAL;1;OK;1:0;
10603;2663;248;;;FINAL;2;OK;0:1;
10604;2663;243;;;PLACEMENT;3;OK;3:2 pd.;
10605;2663;95;;;PLACEMENT;4;OK;2:3 pd.;
10606;2664;260;;;FINAL;1;OK;1:0;
10607;2664;248;;;FINAL;2;OK;0:1;
10608;2664;243;;;PLACEMENT;3;OK;5:2;
10609;2664;213;;;PLACEMENT;4;OK;2:5;
10610;2665;260;;;FINAL;1;OK;3:1;
10611;2665;248;;;FINAL;2;OK;1:3;
10612;2665;243;;;PLACEMENT;3;OK;6:1;
10613;2665;213;;;PLACEMENT;4;OK;1:6;
10614;2666;260;;;FINAL;1;OK;12:0;
10615;2666;243;;;FINAL;2;OK;0:12;
10616;2666;213;;;PLACEMENT;3;OK;5:2;
10617;2666;100;;;PLACEMENT;4;OK;2:5;
10618;2667;260;;;FINAL;1;OK;15:0;
10619;2667;213;;;FINAL;2;OK;0:15;
10620;2667;100;;;PLACEMENT;3;OK;4:0;
10621;2667;223;;;PLACEMENT;4;OK;0:4;
10622;2668;260;;;FINAL;1;OK;8:1;
10623;2668;243;;;FINAL;2;OK;1:8;
10624;2668;100;;;PLACEMENT;3;OK;7:2;
10625;2668;213;;;PLACEMENT;4;OK;2:7;
10626;2669;260;;;FINAL;1;OK;9:1;
10627;2669;243;;;FINAL;2;OK;1:9;
10628;2669;100;;;PLACEMENT;3;OK;3:0;
10629;2669;213;;;PLACEMENT;4;OK;0:3;
10670;2680;260;;;FINAL;1;OK;7:3;
10671;2680;248;;;FINAL;2;OK;3:7;w tabeli zbiorczej en.wiki odwrotnie (1. Rosja, 2. Szwecja)
10672;2680;272;;;PLACEMENT;3;OK;9:0;
10673;2680;213;;;PLACEMENT;4;OK;0:9;
11693;2937;243;;;FINAL;1;OK;7:6;
11694;2937;260;;;FINAL;2;OK;6:7;
11701;2939;259;;;FINAL;1;OK;9:6;
11702;2939;243;;;FINAL;2;OK;6:9;
11705;2940;260;;;FINAL;1;OK;13:4;
11706;2940;214;;;FINAL;2;OK;4:13;
11717;2943;259;;;FINAL;1;OK;6:5;
11718;2943;260;;;FINAL;2;OK;5:6;
11721;2944;260;;;FINAL;1;OK;11:2;
11722;2944;259;;;FINAL;2;OK;2:11;
11725;2945;258;;;FINAL;1;OK;8:7;
11726;2945;260;;;FINAL;2;OK;7:8;
11729;2946;259;;;FINAL;1;OK;9:7;
11730;2946;260;;;FINAL;2;OK;7:9;
11733;2947;258;;;FINAL;1;OK;6:4;
11734;2947;243;;;FINAL;2;OK;4:6;
11737;2948;260;;;FINAL;1;OK;10:9;
11738;2948;243;;;FINAL;2;OK;9:10;
11741;2949;259;;;FINAL;1;OK;8:6;
11742;2949;260;;;FINAL;2;OK;6:8;
11743;2949;211;;;PLACEMENT;3;OK;10:4;
11744;2949;247;;;PLACEMENT;4;OK;4:10;
11745;2950;259;;;FINAL;1;OK;8:5;
11746;2950;260;;;FINAL;2;OK;5:8;
11747;2950;211;;;PLACEMENT;3;OK;8:4;
11748;2950;243;;;PLACEMENT;4;OK;4:8;
11749;2951;258;;;FINAL;1;OK;6:5;
11750;2951;247;;;FINAL;2;OK;5:6;
11751;2951;259;;;PLACEMENT;3;OK;4:3;
11752;2951;211;;;PLACEMENT;4;OK;3:4;
11753;2952;260;;;FINAL;1;OK;13:2;
11754;2952;271;;;FINAL;2;OK;2:13;
11755;2952;259;;;PLACEMENT;3;OK;13:3;
11756;2952;243;;;PLACEMENT;4;OK;3:13;
11757;2953;259;;;FINAL;1;OK;11:2;
11758;2953;243;;;FINAL;2;OK;2:11;
11759;2953;258;;;PLACEMENT;3;OK;8:3;
11760;2953;260;;;PLACEMENT;4;OK;3:8;
11761;2954;260;;;FINAL;1;OK;4:3;
11762;2954;243;;;FINAL;2;OK;3:4;
11763;2954;259;;;PLACEMENT;3;OK;7:6;
11764;2954;258;;;PLACEMENT;4;OK;6:7;
11765;2955;259;;;FINAL;1;OK;10:3;
11766;2955;258;;;FINAL;2;OK;3:10;
11767;2955;243;;;PLACEMENT;3;OK;9:1;
11768;2955;247;;;PLACEMENT;4;OK;1:9;
11769;2956;247;;;FINAL;1;OK;8:2;
11770;2956;260;;;FINAL;2;OK;2:8;
11771;2956;259;;;PLACEMENT;3;OK;8:6;
11772;2956;271;;;PLACEMENT;4;OK;6:8;
11773;2957;247;;;FINAL;1;OK;7:5;
11774;2957;260;;;FINAL;2;OK;5:7;
11775;2957;243;;;PLACEMENT;3;OK;5:4;
11776;2957;211;;;PLACEMENT;4;OK;4:5;
11777;2958;259;;;FINAL;1;OK;7:3;
11778;2958;258;;;FINAL;2;OK;3:7;
11779;2958;243;;;PLACEMENT;3;OK;7:3;
11780;2958;211;;;PLACEMENT;4;OK;3:7;
11781;2959;259;;;FINAL;1;OK;8:7;
11782;2959;260;;;FINAL;2;OK;7:8;
11783;2959;243;;;PLACEMENT;3;OK;9:4;
11784;2959;271;;;PLACEMENT;4;OK;4:9;
11785;2960;247;;;FINAL;1;OK;7:3;
11786;2960;259;;;FINAL;2;OK;3:7;
11787;2960;211;;;PLACEMENT;3;OK;9:4;
11788;2960;258;;;PLACEMENT;4;OK;4:9;
11789;2961;260;;;FINAL;1;OK;5:4;
11790;2961;243;;;FINAL;2;OK;4:5;
11791;2961;259;;;PLACEMENT;3;OK;5:4;
11792;2961;247;;;PLACEMENT;4;OK;4:5;
11793;2962;247;;;FINAL;1;OK;7:6;
11794;2962;260;;;FINAL;2;OK;6:7;
11795;2962;243;;;PLACEMENT;3;OK;9:4;
11796;2962;214;;;PLACEMENT;4;OK;4:9;
11797;2963;258;;;FINAL;1;OK;6:3;
11798;2963;243;;;FINAL;2;OK;3:6;
11799;2963;259;;;PLACEMENT;3;OK;5:2;
11800;2963;260;;;PLACEMENT;4;OK;2:5;
11801;2964;260;;;FINAL;1;OK;5:4;
11802;2964;258;;;FINAL;2;OK;4:5;
11803;2964;259;;;PLACEMENT;3;OK;6:5;
11804;2964;211;;;PLACEMENT;4;OK;5:6;
11805;2965;258;;;FINAL;1;OK;5:4;
11806;2965;243;;;FINAL;2;OK;4:5;
11807;2965;247;;;PLACEMENT;3;OK;6:5;
11808;2965;214;;;PLACEMENT;4;OK;5:6;
11809;2966;247;;;FINAL;1;OK;4:2;
11810;2966;259;;;FINAL;2;OK;2:4;
11811;2966;260;;;PLACEMENT;3;OK;8:5;
11812;2966;211;;;PLACEMENT;4;OK;5:8;
11813;2967;260;;;FINAL;1;OK;9:7;
11814;2967;258;;;FINAL;2;OK;7:9;
11815;2967;243;;;PLACEMENT;3;OK;6:5;
11816;2967;197;;;PLACEMENT;4;OK;5:6;
11817;2968;243;;;FINAL;1;OK;6:4;
11818;2968;258;;;FINAL;2;OK;4:6;
11819;2968;259;;;PLACEMENT;3;OK;5:3;
11820;2968;247;;;PLACEMENT;4;OK;3:5;
11821;2969;241;;;FINAL;1;OK;4:3;
11822;2969;258;;;FINAL;2;OK;3:4;
11823;2969;259;;;PLACEMENT;3;OK;9:8;
11824;2969;260;;;PLACEMENT;4;OK;8:9;
11825;2970;241;;;FINAL;1;OK;5:2;
11826;2970;243;;;FINAL;2;OK;2:5;
11827;2970;260;;;PLACEMENT;3;OK;9:3;
11828;2970;211;;;PLACEMENT;4;OK;3:9;
11829;2971;241;;;FINAL;1;OK;4:3;
11830;2971;260;;;FINAL;2;OK;3:4;
11833;2972;260;;;FINAL;1;OK;9:3;
11834;2972;258;;;FINAL;2;OK;3:9;
11837;2973;243;;;FINAL;1;OK;7:6;
11838;2973;211;;;FINAL;2;OK;6:7;
11839;2973;259;;;PLACEMENT;3;OK;7:6;
11840;2973;258;;;PLACEMENT;4;OK;6:7;
11841;2974;260;;;FINAL;1;OK;8:4;
11842;2974;259;;;FINAL;2;OK;4:8;
11843;2974;243;;;PLACEMENT;3;OK;8:7;
11844;2974;258;;;PLACEMENT;4;OK;7:8;
11845;2975;258;;;FINAL;1;OK;4:2;
11846;2975;259;;;FINAL;2;OK;2:4;
11847;2975;260;;;PLACEMENT;3;OK;9:6;
11848;2975;243;;;PLACEMENT;4;OK;6:9;
11849;2976;211;;;FINAL;1;OK;8:4;
11850;2976;241;;;FINAL;2;OK;4:8;
11851;2976;243;;;PLACEMENT;3;OK;6:1;
11852;2976;259;;;PLACEMENT;4;OK;1:6;
11853;2977;258;;;FINAL;1;OK;4:2;
11854;2977;259;;;FINAL;2;OK;2:4;
11855;2977;243;;;PLACEMENT;3;OK;9:1;
11856;2977;271;;;PLACEMENT;4;OK;1:9;
11857;2978;241;;;FINAL;1;OK;8:3;
11858;2978;258;;;FINAL;2;OK;3:8;
11859;2978;260;;;PLACEMENT;3;OK;7:5;
11860;2978;243;;;PLACEMENT;4;OK;5:7;
11861;2979;258;;;FINAL;1;OK;10:3;
11862;2979;260;;;FINAL;2;OK;3:10;
11863;2979;259;;;PLACEMENT;3;OK;8:7;
11864;2979;241;;;PLACEMENT;4;OK;7:8;
11865;2980;259;;;FINAL;1;OK;7:4;
11866;2980;260;;;FINAL;2;OK;4:7;
11867;2980;241;;;PLACEMENT;3;OK;6:4;
11868;2980;258;;;PLACEMENT;4;OK;4:6;
11869;2981;241;;;FINAL;1;OK;10:5;
11870;2981;211;;;FINAL;2;OK;5:10;
11871;2981;258;;;PLACEMENT;3;OK;6:5;
11872;2981;260;;;PLACEMENT;4;OK;5:6;
11873;2982;260;;;FINAL;1;OK;6:4;
11874;2982;211;;;FINAL;2;OK;4:6;
11875;2982;241;;;PLACEMENT;3;OK;9:5;
11876;2982;213;;;PLACEMENT;4;OK;5:9;
11877;2983;260;;;FINAL;1;OK;6:5;
11878;2983;258;;;FINAL;2;OK;5:6;
11879;2983;243;;;PLACEMENT;3;OK;6:5;
11880;2983;213;;;PLACEMENT;4;OK;5:6;
11881;2984;241;;;FINAL;1;OK;12:4;
11882;2984;258;;;FINAL;2;OK;4:12;
11883;2984;211;;;PLACEMENT;3;OK;10:5;
11884;2984;259;;;PLACEMENT;4;OK;5:10;
11885;2985;258;;;FINAL;1;OK;6:5;
11886;2985;211;;;FINAL;2;OK;5:6;
11887;2985;213;;;PLACEMENT;3;OK;9:4;
11888;2985;259;;;PLACEMENT;4;OK;4:9;
11889;2986;243;;;FINAL;1;OK;5:4;
11890;2986;260;;;FINAL;2;OK;4:5;
11891;2986;259;;;PLACEMENT;3;OK;9:5;
11892;2986;258;;;PLACEMENT;4;OK;5:9;
11893;2987;213;;;FINAL;1;OK;8:7;
11894;2987;211;;;FINAL;2;OK;7:8;
11895;2987;260;;;PLACEMENT;3;OK;10:7;
11896;2987;259;;;PLACEMENT;4;OK;7:10;
11897;2988;260;;;FINAL;1;OK;9:4;
11898;2988;243;;;FINAL;2;OK;4:9;
11899;2988;259;;;PLACEMENT;3;OK;7:6;
11900;2988;241;;;PLACEMENT;4;OK;6:7;
11901;2989;260;;;FINAL;1;OK;5:4;
11902;2989;259;;;FINAL;2;OK;4:5;
11903;2989;213;;;PLACEMENT;3;OK;6:4;
11904;2989;243;;;PLACEMENT;4;OK;4:6;
11905;2990;260;;;FINAL;1;OK;7:3;
11906;2990;211;;;FINAL;2;OK;3:7;
11907;2990;259;;;PLACEMENT;3;OK;8:7;
11908;2990;241;;;PLACEMENT;4;OK;7:8;
11909;2991;241;;;FINAL;1;OK;7:6;
11910;2991;260;;;FINAL;2;OK;6:7;
11911;2991;243;;;PLACEMENT;3;OK;9:5;
11912;2991;213;;;PLACEMENT;4;OK;5:9;
11913;2992;260;;;FINAL;1;OK;7:4;
11914;2992;211;;;FINAL;2;OK;4:7;
11915;2992;243;;;PLACEMENT;3;OK;9:8;
11916;2992;248;;;PLACEMENT;4;OK;8:9;
11917;2993;258;;;FINAL;1;OK;11:5;
11918;2993;260;;;FINAL;2;OK;5:11;
11919;2993;211;;;PLACEMENT;3;OK;9:8;
11920;2993;259;;;PLACEMENT;4;OK;8:9;
11921;2994;260;;;FINAL;1;OK;7:6;
11922;2994;259;;;FINAL;2;OK;6:7;
11923;2994;211;;;PLACEMENT;3;OK;5:4;
11924;2994;258;;;PLACEMENT;4;OK;4:5;
11925;2995;241;;;FINAL;1;OK;8:7;
11926;2995;260;;;FINAL;2;OK;7:8;
11927;2995;243;;;PLACEMENT;3;OK;8:2;
11928;2995;258;;;PLACEMENT;4;OK;2:8;
11929;2996;260;;;FINAL;1;OK;9:4;
11930;2996;259;;;FINAL;2;OK;4:9;
11931;2996;243;;;PLACEMENT;3;OK;10:7;
11932;2996;248;;;PLACEMENT;4;OK;7:10;
11933;2997;243;;;FINAL;1;OK;9:4;
11934;2997;260;;;FINAL;2;OK;4:9;
11935;2997;258;;;PLACEMENT;3;OK;7:5;
11936;2997;259;;;PLACEMENT;4;OK;5:7;
11937;2998;260;;;FINAL;1;OK;8:5;
11938;2998;259;;;FINAL;2;OK;5:8;
11939;2998;211;;;PLACEMENT;3;OK;10:2;
11940;2998;243;;;PLACEMENT;4;OK;2:10;
11941;2999;259;;;FINAL;1;OK;7:6;
11942;2999;258;;;FINAL;2;OK;6:7;
11945;3000;248;;;FINAL;1;OK;9:4;
11946;3000;271;;;FINAL;2;OK;4:9;
11949;3001;258;;;FINAL;1;OK;5:3;
11950;3001;243;;;FINAL;2;OK;3:5;
11953;3002;260;;;FINAL;1;OK;9:4;
11954;3002;258;;;FINAL;2;OK;4:9;
11957;3003;258;;;FINAL;1;OK;7:6;
11958;3003;243;;;FINAL;2;OK;6:7;
11961;3004;259;;;FINAL;1;OK;5:4;
11962;3004;260;;;FINAL;2;OK;4:5;
11965;3005;260;;;FINAL;1;OK;6:5;
11966;3005;259;;;FINAL;2;OK;5:6;
11969;3006;241;;;FINAL;1;OK;7:5;
11970;3006;259;;;FINAL;2;OK;5:7;
11973;3007;243;;;FINAL;1;OK;5:3;
11974;3007;211;;;FINAL;2;OK;3:5;
11975;3007;259;;;PLACEMENT;3;OK;7:4;
11976;3007;241;;;PLACEMENT;4;OK;4:7;
11977;3008;260;;;FINAL;1;OK;8:6;
11978;3008;258;;;FINAL;2;OK;6:8;
11979;3008;259;;;PLACEMENT;3;OK;9:5;
11980;3008;248;;;PLACEMENT;4;OK;5:9;
11981;3009;243;;;FINAL;1;OK;7:6;
11982;3009;260;;;FINAL;2;OK;6:7;
11983;3009;211;;;PLACEMENT;3;OK;9:6;
11984;3009;209;;;PLACEMENT;4;OK;6:9;
11985;3010;258;;;FINAL;1;OK;8:2;
11986;3010;260;;;FINAL;2;OK;2:8;
11987;3010;248;;;PLACEMENT;3;OK;13:7;
11988;3010;211;;;PLACEMENT;4;OK;7:13;
11989;3011;260;;;FINAL;1;OK;8:5;
11990;3011;243;;;FINAL;2;OK;5:8;
11991;3011;209;;;PLACEMENT;3;OK;12:4;
11992;3011;211;;;PLACEMENT;4;OK;4:12;
11993;3012;248;;;FINAL;1;OK;6:5;
11994;3012;258;;;FINAL;2;OK;5:6;
11995;3012;260;;;PLACEMENT;3;OK;9:3;
11996;3012;211;;;PLACEMENT;4;OK;3:9;
11997;3013;259;;;FINAL;1;OK;8:6;
11998;3013;243;;;FINAL;2;OK;6:8;
11999;3013;258;;;PLACEMENT;3;OK;7:6;
12000;3013;211;;;PLACEMENT;4;OK;6:7;
12001;3014;260;;;FINAL;1;OK;10:5;
12002;3014;258;;;FINAL;2;OK;5:10;
12003;3014;259;;;PLACEMENT;3;OK;6:4;
12004;3014;211;;;PLACEMENT;4;OK;4:6;
12005;3015;260;;;FINAL;1;OK;5:4;
12006;3015;243;;;FINAL;2;OK;4:5;
12007;3015;259;;;PLACEMENT;3;OK;8:6;
12008;3015;271;;;PLACEMENT;4;OK;6:8;
12009;3016;259;;;FINAL;1;OK;8:7;
12010;3016;248;;;FINAL;2;OK;7:8;
12011;3016;258;;;PLACEMENT;3;OK;8:4;
12012;3016;211;;;PLACEMENT;4;OK;4:8;
12013;3017;260;;;FINAL;1;OK;7:6;
12014;3017;259;;;FINAL;2;OK;6:7;
12015;3017;243;;;PLACEMENT;3;OK;7:4;
12016;3017;213;;;PLACEMENT;4;OK;4:7;
12017;3018;248;;;FINAL;1;OK;7:6;
12018;3018;258;;;FINAL;2;OK;6:7;
12019;3018;213;;;PLACEMENT;3;OK;7:4;
12020;3018;211;;;PLACEMENT;4;OK;4:7;
12021;3019;260;;;FINAL;1;OK;6:5;
12022;3019;243;;;FINAL;2;OK;5:6;
12023;3019;259;;;PLACEMENT;3;OK;8:6;
12024;3019;248;;;PLACEMENT;4;OK;6:8;
12025;3020;248;;;FINAL;1;OK;6:4;
12026;3020;260;;;FINAL;2;OK;4:6;
12027;3020;258;;;PLACEMENT;3;OK;6:2;
12028;3020;209;;;PLACEMENT;4;OK;2:6;
12029;3021;260;;;FINAL;1;OK;10:5;
12030;3021;258;;;FINAL;2;OK;5:10;
12031;3021;259;;;PLACEMENT;3;OK;6:5;
12032;3021;243;;;PLACEMENT;4;OK;5:6;
12033;3022;258;;;FINAL;1;OK;6:3;
12034;3022;260;;;FINAL;2;OK;3:6;
12035;3022;271;;;PLACEMENT;3;OK;7:6;
12036;3022;259;;;PLACEMENT;4;OK;6:7;
12037;3023;258;;;FINAL;1;OK;9:5;
12038;3023;260;;;FINAL;2;OK;5:9;
12039;3023;271;;;PLACEMENT;3;OK;8:6;
12040;3023;241;;;PLACEMENT;4;OK;6:8;
12041;3024;260;;;FINAL;1;OK;5:4;
12042;3024;259;;;FINAL;2;OK;4:5;
12043;3024;241;;;PLACEMENT;3;OK;7:4;
12044;3024;248;;;PLACEMENT;4;OK;4:7;
12045;3025;260;;;FINAL;1;OK;9:3;
12046;3025;259;;;FINAL;2;OK;3:9;
12047;3025;258;;;PLACEMENT;3;OK;7:2;
12048;3025;211;;;PLACEMENT;4;OK;2:7;
12049;3026;260;;;FINAL;1;OK;5:4;
12050;3026;258;;;FINAL;2;OK;4:5;
12051;3026;259;;;PLACEMENT;3;OK;6:5;
12052;3026;248;;;PLACEMENT;4;OK;5:6;
12053;3027;258;;;FINAL;1;OK;8:5;
12054;3027;260;;;FINAL;2;OK;5:8;
12055;3027;271;;;PLACEMENT;3;OK;10:4;
12056;3027;243;;;PLACEMENT;4;OK;4:10;
12057;3028;258;;;FINAL;1;OK;7:4;
12058;3028;260;;;FINAL;2;OK;4:7;
12059;3028;241;;;PLACEMENT;3;OK;9:6;
12060;3028;248;;;PLACEMENT;4;OK;6:9;
12061;3029;258;;;FINAL;1;OK;5:4;
12062;3029;259;;;FINAL;2;OK;4:5;
12063;3029;271;;;PLACEMENT;3;OK;10:7;
12064;3029;260;;;PLACEMENT;4;OK;7:10;
12065;3030;211;;;FINAL;1;OK;8:4;
12066;3030;259;;;FINAL;2;OK;4:8;
12067;3030;258;;;PLACEMENT;3;OK;9:5;
12068;3030;271;;;PLACEMENT;4;OK;5:9;
12069;3031;258;;;FINAL;1;OK;6:5;
12070;3031;260;;;FINAL;2;OK;5:6;
12071;3031;259;;;PLACEMENT;3;OK;8:4;
12072;3031;271;;;PLACEMENT;4;OK;4:8;
12073;3032;259;;;FINAL;1;OK;6:5;
12074;3032;271;;;FINAL;2;OK;5:6;
12075;3032;243;;;PLACEMENT;3;OK;10:3;
12076;3032;260;;;PLACEMENT;4;OK;3:10;
12077;3033;241;;;FINAL;1;OK;9:7;
12078;3033;258;;;FINAL;2;OK;7:9;
12079;3033;243;;;PLACEMENT;3;OK;7:4;
12080;3033;259;;;PLACEMENT;4;OK;4:7;
12081;3034;259;;;FINAL;1;OK;8:4;
12082;3034;260;;;FINAL;2;OK;4:8;
12083;3034;258;;;PLACEMENT;3;OK;6:4;
12084;3034;271;;;PLACEMENT;4;OK;4:6;
12085;3035;260;;;FINAL;1;OK;5:4;
12086;3035;259;;;FINAL;2;OK;4:5;
12087;3035;258;;;PLACEMENT;3;OK;9:3;
12088;3035;271;;;PLACEMENT;4;OK;3:9;
12089;3036;260;;;FINAL;1;OK;7:5;
12090;3036;258;;;FINAL;2;OK;5:7;
12091;3036;259;;;PLACEMENT;3;OK;8:4;
12092;3036;243;;;PLACEMENT;4;OK;4:8;
12093;3037;258;;;FINAL;1;OK;6:5;
12094;3037;271;;;FINAL;2;OK;5:6;
12095;3037;260;;;PLACEMENT;3;OK;6:4;
12096;3037;209;;;PLACEMENT;4;OK;4:6;
12097;3038;260;;;FINAL;1;OK;7:2;
12098;3038;259;;;FINAL;2;OK;2:7;
12099;3038;235;;;PLACEMENT;3;OK;8:6;
12100;3038;258;;;PLACEMENT;4;OK;6:8;
12101;3039;213;;;FINAL;1;OK;6:4;
12102;3039;260;;;FINAL;2;OK;4:6;
12103;3039;241;;;PLACEMENT;3;OK;7:3;
12104;3039;258;;;PLACEMENT;4;OK;3:7;
12105;3040;258;;;FINAL;1;OK;8:4;
12106;3040;271;;;FINAL;2;OK;4:8;
12107;3040;248;;;PLACEMENT;3;OK;5:2;
12108;3040;260;;;PLACEMENT;4;OK;2:5;
12109;3041;268;;;FINAL;1;OK;6:5;
12110;3041;211;;;FINAL;2;OK;5:6;
12111;3041;241;;;PLACEMENT;3;OK;5:3;
12112;3041;199;;;PLACEMENT;4;OK;3:5;
12113;3042;241;;;FINAL;1;OK;5:3;
12114;3042;209;;;FINAL;2;OK;3:5;
12115;3042;260;;;PLACEMENT;3;OK;6:4;
12116;3042;248;;;PLACEMENT;4;OK;4:6;
12117;3043;258;;;FINAL;1;OK;5:1;
12118;3043;211;;;FINAL;2;OK;1:5;
12119;3043;197;;;PLACEMENT;3;OK;5:3;
12120;3043;209;;;PLACEMENT;4;OK;3:5;
12121;3044;258;;;FINAL;1;OK;6:2;
12122;3044;259;;;FINAL;2;OK;2:6;
12123;3044;241;;;PLACEMENT;3;OK;5:4;
12124;3044;197;;;PLACEMENT;4;OK;4:5;
12125;3045;259;;;FINAL;1;OK;9:3;
12126;3045;241;;;FINAL;2;OK;3:9;
12127;3045;209;;;PLACEMENT;3;OK;7:6;
12128;3045;211;;;PLACEMENT;4;OK;6:7;
12129;3046;258;;;FINAL;1;OK;8:4;
12130;3046;260;;;FINAL;2;OK;4:8;
12131;3046;213;;;PLACEMENT;3;OK;10:3;
12132;3046;199;;;PLACEMENT;4;OK;3:10;
12133;3047;241;;;FINAL;1;OK;5:4;
12134;3047;258;;;FINAL;2;OK;4:5;
12135;3047;269;;;PLACEMENT;3;OK;6:3;
12136;3047;213;;;PLACEMENT;4;OK;3:6;
12137;3048;260;;;FINAL;1;OK;9:2;
12138;3048;243;;;FINAL;2;OK;2:9;
12139;3048;259;;;PLACEMENT;3;OK;7:5;
12140;3048;258;;;PLACEMENT;4;OK;5:7;
12141;3049;95;;Team Koe;FINAL;1;OK;5:3;
12142;3049;145;;Team Zou;FINAL;2;OK;3:5;
12145;3050;95;;Team Jones;FINAL;1;OK;9:6;
12146;3050;259;;Team Tirinzoni;FINAL;2;OK;6:9;
12149;3051;243;;Skaslien / Nedregotten;FINAL;1;OK;8:3;
12150;3051;95;;Walker / Muyres;FINAL;2;OK;3:8;
12153;3052;270;;;FINAL;1;OK;16:12;
12154;3052;214;;;FINAL;2;OK;12:16;
12165;3055;274;;;FINAL;1;OK;20:2;
12166;3055;214;;;FINAL;2;OK;2:20;
12169;3056;274;;;FINAL;1;OK;12:7;
12170;3056;270;;;FINAL;2;OK;7:12;
12173;3057;270;;;FINAL;1;OK;10:10 pd.;tytuł dla zwycięzcy grupy
12174;3057;274;;;FINAL;2;OK;10:10 pd.;tytuł dla zwycięzcy grupy
12181;3059;274;;;FINAL;1;OK;13:12;
12182;3059;270;;;FINAL;2;OK;12:13;
12185;3060;274;;;FINAL;1;OK;25:12;
12186;3060;283;;;FINAL;2;OK;12:25;
12189;3061;274;;;FINAL;1;OK;10:6;
12190;3061;270;;;FINAL;2;OK;6:10;
12193;3062;274;;;FINAL;1;OK;16:8;
12194;3062;197;;;FINAL;2;OK;8:16;
12197;3063;274;;;FINAL;1;OK;40:12;
12198;3063;283;;;FINAL;2;OK;12:40;
12201;3064;283;;;FINAL;1;OK;34:20;
12202;3064;274;;;FINAL;2;OK;20:34;
12205;3065;274;;;FINAL;1;OK;34:2;
12206;3065;283;;;FINAL;2;OK;2:34;
12209;3066;274;;;FINAL;1;OK;6:0;
12210;3066;197;;;FINAL;2;OK;0:6;
12213;3067;274;;;FINAL;1;OK;30:10;
12214;3067;287;;;FINAL;2;OK;10:30;
12217;3068;274;;;FINAL;1;OK;32:12;
12218;3068;283;;;FINAL;2;OK;12:32;
12221;3069;283;;;FINAL;1;OK;26:4;
12222;3069;270;;;FINAL;2;OK;4:26;
12224;3070;283;;;FINAL;1;OK;58:0;
12225;3070;283;(2);Nowa Zelandia Maori;FINAL;2;OK;0:58;
12228;3071;283;;;FINAL;1;OK;34:0;
12229;3071;274;;;FINAL;2;OK;0:34;
12230;3071;197;;;PLACEMENT;3;OK;24:0;
12231;3071;7;;Pacific Islands;PLACEMENT;4;OK;0:24;wyspy Pacyfiku – bez Australii i Nowej Zelandii
12232;3072;274;;;FINAL;1;OK;22:12;
12233;3072;283;;;FINAL;2;OK;12:22;
12234;3072;197;;;PLACEMENT;3;OK;54:0;
12235;3072;214;;;PLACEMENT;4;OK;0:54;
12236;3073;274;;;FINAL;1;OK;23:16;
12237;3073;283;;;FINAL;2;OK;16:23;
12240;3074;274;;;FINAL;1;OK;54:4;
12241;3074;283;;;FINAL;2;OK;4:54;
12244;3075;274;;;FINAL;1;OK;34:10;
12245;3075;283;;;FINAL;2;OK;10:34;
12248;3076;197;;;FINAL;1;OK;44:12;
12249;3076;274;;;FINAL;2;OK;12:44;
12250;3076;214;;;PLACEMENT;3;OK;52:0;
12251;3076;7;;Pacific Island Barbarians;PLACEMENT;4;OK;0:52;wyspy Pacyfiku – bez Australii i Nowej Zelandii | drużyna zastąpiła Nową Zelandię
12252;3077;214;;;FINAL;1;OK;42:40;
12253;3077;197;;;FINAL;2;OK;40:42;
12254;3077;268;;;PLACEMENT;3;OK;16:14;
12255;3077;274;;;PLACEMENT;4;OK;14:16;
12256;3078;214;;;FINAL;1;OK;38:34;
12257;3078;197;;;FINAL;2;OK;34:38;
12258;3078;274;;;PLACEMENT;3;OK;58:45;
12259;3078;271;;;PLACEMENT;4;OK;45:58;
12260;3079;197;;;FINAL;1;OK;28:24;
12261;3079;214;;;FINAL;2;OK;24:28;
12264;3080;197;;;FINAL;1;OK;50:38;
12265;3080;214;;;FINAL;2;OK;38:50;
12266;3080;274;;;PLACEMENT;3;OK;70:24;
12267;3080;224;;;PLACEMENT;4;OK;24:70;
12268;3081;274;;;FINAL;1;OK;24:10;
12269;3081;283;;;FINAL;2;OK;10:24;
12272;3082;283;;;FINAL;1;OK;17:15;
12273;3082;274;;;FINAL;2;OK;15:17;
12276;3083;274;;;FINAL;1;OK;22:20;
12277;3083;283;;;FINAL;2;OK;20:22;
12279;3084;274;;;FINAL;1;OK;44:4;
12280;3084;270;;;FINAL;2;OK;4:44;
12282;3085;283;;;FINAL;1;OK;24:0;
12283;3085;274;;;FINAL;2;OK;0:24;
12285;3086;274;;;FINAL;1;OK;16:12 pd.;
12286;3086;283;;;FINAL;2;OK;12:16 pd.;
12288;3087;274;;;FINAL;1;OK;46:16;
12289;3087;197;;;FINAL;2;OK;16:46;
12292;3088;283;;;FINAL;1;OK;16:12;
12293;3088;274;;;FINAL;2;OK;12:16;
12296;3089;274;;;FINAL;1;OK;30:8;
12297;3089;197;;;FINAL;2;OK;8:30;
12300;3090;283;;;FINAL;1;OK;22:18;
12301;3090;274;;;FINAL;2;OK;18:22;
12304;3091;274;;;FINAL;1;OK;34:8;
12305;3091;283;;;FINAL;2;OK;8:34;
12385;3116;197;;;FINAL;1;OK;68:6;
12386;3116;214;;;FINAL;2;OK;6:68;
12389;3117;197;;;FINAL;1;OK;36:12;
12390;3117;224;;;FINAL;2;OK;12:36;
12393;3118;214;;;FINAL;1;OK;38:16;
12394;3118;268;;;FINAL;2;OK;16:38;
12397;3119;268;;;FINAL;1;OK;28:16;
12398;3119;258;;;FINAL;2;OK;16:28;
12399;3119;170;;;PLACEMENT;3;OK;40:16;
12400;3119;224;;;PLACEMENT;4;OK;16:40;
12424;3126;197;;;FINAL;1;OK;28:24;
12425;3126;214;;;FINAL;2;OK;24:28;
15290;3843;211;;Femina BK;FINAL;2;OK;1:3;klub, bez uznania DBU
15292;3843;214;;;PLACEMENT;4;OK;0:2;
15300;3845;271;;;FINAL;2;OK;0:2;
15301;3845;260;;;PLACEMENT;3;OK;0:0 k. 4:3;
15302;3845;197;;;PLACEMENT;4;OK;0:0 k. 3:4;
15311;3848;213;;;FINAL;1;OK;4:2;
15312;3848;95;;Canada East;FINAL;2;OK;2:4;
15315;3849;95;;;FINAL;1;OK;6:5 pd.;
15316;3849;213;;;FINAL;2;OK;5:6 pd.;
15319;3850;213;;;FINAL;1;OK;5:4, 5:5;dwumecz – punkty 3:1
15320;3850;95;;;FINAL;2;OK;4:5, 5:5;
15321;3850;100;;;PLACEMENT;3;OK;9:0;
15322;3850;260;;;PLACEMENT;4;OK;0:9;
15323;3851;95;;;FINAL;1;OK;3:1;
15324;3851;213;;;FINAL;2;OK;1:3;
15325;3851;100;;;PLACEMENT;3;OK;10:3;
15326;3851;260;;;PLACEMENT;4;OK;3:10;
15327;3852;213;;;FINAL;1;OK;9:3;
15328;3852;95;;;FINAL;2;OK;3:9;
15329;3852;100;;;PLACEMENT;3;OK;11:6;
15330;3852;260;;;PLACEMENT;4;OK;6:11;
15331;3853;213;;;FINAL;1;OK;5:4 pd.;
15332;3853;95;;;FINAL;2;OK;4:5 pd.;
15333;3853;260;;;PLACEMENT;3;OK;10:9 pd.;
15334;3853;100;;;PLACEMENT;4;OK;9:10 pd.;
15335;3854;213;;;FINAL;1;OK;6:5 pd., 6:3;
15336;3854;95;;;FINAL;2;OK;5:6 pd., 3:6;
15337;3854;100;;;PLACEMENT;3;OK;19:1;
15338;3854;260;;;PLACEMENT;4;OK;1:19;
15339;3855;213;;;FINAL;1;OK;8:4, 7:5;
15340;3855;95;;;FINAL;2;OK;4:8, 5:7;
15343;3856;213;;;FINAL;1;OK;8:2, 13:0;
15344;3856;95;;;FINAL;2;OK;2:8, 0:13;
15347;3857;213;;;FINAL;1;OK;7:4, 11:5;
15348;3857;95;;;FINAL;2;OK;4:7, 5:11;
15351;3858;213;;;FINAL;1;OK;11:4, 5:1;
15352;3858;95;;;FINAL;2;OK;4:11, 1:5;
15359;3860;213;;;FINAL;1;OK;4:2, 7:3;
15360;3860;95;;;FINAL;2;OK;2:4, 3:7;
15363;3861;213;;;FINAL;1;OK;3:2;
15364;3861;95;;;FINAL;2;OK;2:3;
15369;3863;241;;;FINAL;2;OK;18:28;
15371;3863;243;;;PLACEMENT;4;OK;38:41 pd.;
\.

-- usunięte wiersze tabel bez „dzieci” (gospodarze, wyniki) – od razu
DELETE FROM event_country_role WHERE (event_id, country_id, role) IN ((72, 100, 'MOVED'), (1657, 248, 'CANCELLED'));
DELETE FROM result WHERE id IN (1523, 1525);
-- unikalne nazwy wierszy zmienianych lub usuwanych – tymczasowy przedrostek (żeby nowe nazwy nie zderzyły się ze starymi)
-- nowe i zmienione wiersze – od rodziców do dzieci (kolejność kluczy obcych)
INSERT INTO event (id, series_id, year, number, ident, cancelled, note) SELECT id, series_id, year, number, ident, cancelled, note FROM s_event
ON CONFLICT (id) DO UPDATE SET series_id = EXCLUDED.series_id, year = EXCLUDED.year, number = EXCLUDED.number, ident = EXCLUDED.ident, cancelled = EXCLUDED.cancelled, note = EXCLUDED.note;
INSERT INTO event_country_role (event_id, country_id, role, cities, note) SELECT event_id, country_id, role, cities, note FROM s_event_country_role
ON CONFLICT (event_id, country_id, role) DO UPDATE SET cities = EXCLUDED.cities, note = EXCLUDED.note;
INSERT INTO competition (id, event_id, discipline_event_id, gender, kind, note) SELECT id, event_id, discipline_event_id, gender, kind, note FROM s_competition
ON CONFLICT (id) DO UPDATE SET event_id = EXCLUDED.event_id, discipline_event_id = EXCLUDED.discipline_event_id, gender = EXCLUDED.gender, kind = EXCLUDED.kind, note = EXCLUDED.note;
INSERT INTO result (id, competition_id, country_id, team_suffix, club_or_team, stage, place, status, score, note) SELECT id, competition_id, country_id, team_suffix, club_or_team, stage, place, status, score, note FROM s_result
ON CONFLICT (id) DO UPDATE SET competition_id = EXCLUDED.competition_id, country_id = EXCLUDED.country_id, team_suffix = EXCLUDED.team_suffix, club_or_team = EXCLUDED.club_or_team, stage = EXCLUDED.stage, place = EXCLUDED.place, status = EXCLUDED.status, score = EXCLUDED.score, note = EXCLUDED.note;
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
SELECT 'competition' AS tabela, (SELECT count(*) FROM competition) AS w_bazie, 3864 AS w_plikach, CASE WHEN (SELECT count(*) FROM competition) = 3864 THEN 'OK' ELSE 'ROZNICA' END AS kontrola
UNION ALL
SELECT 'result' AS tabela, (SELECT count(*) FROM result) AS w_bazie, 15375 AS w_plikach, CASE WHEN (SELECT count(*) FROM result) = 15375 THEN 'OK' ELSE 'ROZNICA' END AS kontrola;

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
\echo 'ZAPISANO przyrost 006'
\else
ROLLBACK;
\echo 'PROBA przyrostu 006 - nic nie zapisano (ROLLBACK)'
\endif
\encoding :enc_przed
