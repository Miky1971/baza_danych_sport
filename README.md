# baza_danych_sport

Baza wyników sportowych: C# / ASP.NET Core (backend) <-> PostgreSQL 18 (baza danych) <-> HTML / CSS / JavaScript (frontend).

Baza zawiera medalistów (miejsca 1–4) zawodów reprezentacji: igrzysk olimpijskich, mistrzostw świata i Europy, innych igrzysk i turniejów – razem z gospodarzami, miastami i państwami historycznymi.

Backend (API) i frontend jeszcze nie są w repozytorium. Na razie jest struktura bazy, dane i skrypty importu.

## Zawartość

| Ścieżka | Co to jest |
|---|---|
| `sql/schema_db_sports.sql` | Struktura bazy: typy (ENUM) i tabele |
| `import/*.csv` | Dane, jeden plik na tabelę (separator `;`, UTF-8) |
| `import/pictograms.sql` | Piktogramy dyscyplin (SVG) do `discipline_event.pictogram` |
| `sql/import.sql` | Pełny import wszystkich plików CSV do pustej bazy |
| `sql/przyrosty/przyrost_NNN.sql` | Przyrosty – aktualizacja bazy zaimportowanej z wcześniejszej wersji |
| `sql/przyrosty/lista.txt` | Lista przyrostów: data, zmienione tabele, opis |
| `piktogramy/dyscypliny/` | Piktogramy dyscyplin (SVG) |
| `piktogramy/flagi/` | Flagi krajów (SVG); ścieżka jest zapisana w `country.path_flag` |

## Tabele

| Tabela | Zawartość |
|---|---|
| `country` | Kraje, terytoria, państwa historyczne i nieuznawane, grupy (np. Niemcy / RFN) |
| `discipline_family` | Rodziny dyscyplin |
| `discipline` | Dyscypliny z federacjami światowymi, europejskimi i polskimi |
| `discipline_event` | Konkurencje w dyscyplinie |
| `event_series` | Serie imprez (np. mistrzostwa świata, mistrzostwa Europy) |
| `event` | Jedna edycja serii (rok, numer) |
| `event_country_role` | Gospodarze edycji (HOST, COHOST, MOVED, CANCELLED…) i miasta |
| `competition` | Konkurencja na danej edycji: mężczyźni / kobiety / mieszane (OFFICIAL, DEMO, EXHIBITION) |
| `result` | Miejsca 1–4 w konkurencji |
| `tag` | Dodatkowe oznaczenia autora (dla działania bazy nieistotne) |

Kolumny `id` służą tylko do połączeń i nie zmieniają się między wersjami. Kolejność wyświetlania wyznaczają kolumny `lp`.

## Wymagania

- PostgreSQL 18 (starsze wersje też powinny działać)
- `psql` (wiersz poleceń albo PSQL Tool w pgAdminie)

## Pełny import (nowa baza)

1. Utwórz bazę i jej strukturę:
   ```sql
   CREATE DATABASE sports;
   ```
   a potem, połączony z bazą `sports`:
   ```
   \i 'ścieżka/do/repo/sql/schema_db_sports.sql'
   ```
2. **Zmień ścieżki.** `sql/import.sql`, `import/pictograms.sql` i przyrosty zawierają ścieżkę autora `C:/Users/Marek/Documents/Firmatic/CSharp/baza_danych_sport/`. Zamień ją na ścieżkę swojej kopii repozytorium (znajdź i zamień w edytorze tekstu).
3. Uruchom import, połączony z bazą `sports`:
   ```
   \i 'ścieżka/do/repo/sql/import.sql'
   ```
   `\copy` czyta pliki po stronie klienta, więc serwer nie potrzebuje dostępu do katalogu repozytorium. Wszystko idzie w jednej transakcji: błąd w dowolnym kroku = nic nie zostaje zapisane.

## Przyrosty (baza z wcześniejszej wersji)

Wykonaj przyrosty nowsze niż Twoja wersja **po kolei, bez pomijania** (lista: `sql/przyrosty/lista.txt`).
Każdy plik można uruchomić na dwa sposoby, połączony z bazą `sports`:

1. **Próba** – nic nie zapisuje (na końcu ROLLBACK). Sprawdź, czy nie ma błędów i czy kontrola na końcu pokazuje same OK:
   ```
   \i 'ścieżka/do/repo/sql/przyrosty/przyrost_005.sql'
   ```
2. **Zapis** – to samo, ale na końcu COMMIT:
   ```
   \set zapisz
   \i 'ścieżka/do/repo/sql/przyrosty/przyrost_005.sql'
   \unset zapisz
   ```

Jeśli Twoja wersja jest starsza niż `przyrost_001`, zrób pełny import.

## Licencja

- Kod (`sql/`) i piktogramy (`piktogramy/`): [MIT](LICENSE)
- Flagi (`piktogramy/flagi/`): obecne kraje i terytoria z [flag-icons](https://github.com/lipis/flag-icons) (MIT); flagi historyczne, nieuznawane i regionalne z [Wikimedia Commons](https://commons.wikimedia.org/) (głównie domena publiczna; dla każdego kraju plik wskazany w Wikidanych, właściwość P41)
- Dane (`import/*.csv`): [CC BY-SA 4.0](import/LICENSE) – zebrane głównie z Wikipedii

## License

- Code (`sql/`) and pictograms (`piktogramy/`): [MIT](LICENSE)
- Flags (`piktogramy/flagi/`): current countries and territories from [flag-icons](https://github.com/lipis/flag-icons) (MIT); historical, unrecognised and regional flags from [Wikimedia Commons](https://commons.wikimedia.org/) (mostly public domain; the file chosen per country is the one linked in Wikidata, property P41)
- Data (`import/*.csv`): [CC BY-SA 4.0](import/LICENSE) – compiled mainly from Wikipedia
