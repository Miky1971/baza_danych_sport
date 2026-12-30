## Schemat tabel (rysunek, stan 2026-12-20 – zgodny z sql/schema_db_sports.sql)

Wszystkie tabele z polami i połączeniami. Strzałka ───► prowadzi od klucza obcego (FK) do klucza głównego (PK); ┄┄► to powiązanie logiczne bez FK (tagi).
Przy polach podany typ, gdy to ENUM, tablica, smallint, boolean, varchar albo bytea; pozostałe pola to text (id i FK – integer).

```
  ┌────────────────────────────────┐
  │ event_series  (seria imprez)   │
  ├────────────────────────────────┤
  │ PK id                          │
  │    name         UNIQUE         │
  │    short        UNIQUE         │
  │    type         event_type     │
  │    scope        scope          │
  │    region       region         │
  │    athletes     athletes       │
  │    team_format  team_format    │
  │    season       season         │
  │    gender       gender         │   N serii : 1 dyscyplina (igrzyska: NULL)
  │ FK discipline_id ──────────────┼───────────────────────────────────────────────────────────┐
  │ CHECK igrzyska (OLYMPIC_GAMES, │                                                           │
  │   OTHER_GAMES) ⇔ discipline_id │                                                           │
  │   IS NULL                      │                                                           │
  └───────────────┬────────────────┘                                                           │
                  ▲                                                                            │
                  │ 1 seria : N imprez                                                         │
                  │                                                                            │
  ┌───────────────┴────────────────┐            ┌────────────────────────────────────┐         │
  │ event   (impreza)              │            │ event_country_role  (gospodarze)   │         │
  ├────────────────────────────────┤   1 : N    ├────────────────────────────────────┤         │
  │ PK id                          │◄───────────┤ PK FK event_id                     │         │
  │ FK series_id                   │            │ PK FK country_id ──────────────────┼─────┐   │
  │    year       smallint         │            │ PK    role    host_role            │     │   │
  │    number     smallint         │            │       cities  text[]               │     │   │
  │    ident, note                 │            │       note                         │     │   │
  │    cancelled  boolean          │            │ UNIQUE (event_id) WHERE role=HOST  │     │   │
  └───────────────┬────────────────┘            └────────────────────────────────────┘     │   │
                  ▲                                                                        │   │
                  │ 1 impreza : N konkurencji w programie                                  │   │
                  │                                                                        │   │
  ┌───────────────┴────────────────┐            ┌────────────────────────────────────┐     │   │
  │competition (konkur. w programie│            │ discipline_event  (konkurencja)    │     │   │
  ├────────────────────────────────┤            ├────────────────────────────────────┤     │   │
  │ PK id                          │            │ PK id                              │     │   │
  │ FK event_id                    │   N : 1    │ FK discipline_id                   │     │   │
  │ FK discipline_event_id ────────┼───────────►│    name                            │     │   │
  │    gender  gender              │            │    category  discipline_category   │     │   │
  │    kind    competition_kind    │            │    season    season                │     │   │
  │    note                        │            │    para      boolean               │     │   │
  └───────────────┬────────────────┘            │    pictogram bytea                 │     │   │
                  ▲                             │    tags      varchar(3)[] ┄┄┄┄┄┄┄┄┄┼┄┄┐  │   │
                  │ 1 konkurencja : N wyników   │    olympic_debut  smallint         │  ┆  │   │
                  │                             │    note                            │  ┆  │   │
  ┌───────────────┴────────────────┐            │ UNIQUE (discipline_id, name)       │  ┆  │   │
  │ result                         │            └────────────────────────┬───────────┘  ┆  │   │
  ├────────────────────────────────┤                                     │              ┆  │   │
  │ PK id                          │                                     │ N : 1        ┆  │   │
  │ FK competition_id              │                                     ▼              ┆  │   │
  │ FK country_id                  │            ┌────────────────────────┴───────────┐  ┆  │   │
  │    team_suffix, club_or_team   │            │ discipline  (dyscyplina)           │  ┆  │   │
  │    stage   stage               │            ├────────────────────────────────────┤  ┆  │   │
  │    place   smallint  (> 0)     │            │ PK id                              │◄─┼──┼───┘
  │    status  result_status       │            │    name                            │  ┆  │
  │    score, note                 │            │    fed_world, fed_europe,          │  ┆  │
  │ CHECK status OK → place        │            │    fed_poland                      │  ┆  │
  │ CHECK NR/DNS/DNF/EXH → bez     │            │    fed_world_old, fed_europe_old,  │  ┆  │
  │       place                    │            │    fed_poland_old        text[]    │  ┆  │
  │ UNIQUE (competition_id,        │            │    fed_world_year, fed_europe_year,│  ┆  │
  │   country_id) – jedna drużyna  │            │    fed_poland_year       smallint  │  ┆  │
  │   główna kraju (bez 1, 2)      │            │    fed_poland_year_into_fed_world, │  ┆  │
  └───────────────┬────────────────┘            │    fed_poland_year_into_fed_europe │  ┆  │
                  │                             │                          smallint  │  ┆  │
                  │ N wyników : 1 kraj          │    note                            │  ┆  │
                  │                             │ FK discipline_family_id            │  ┆  │
                  │                             │    lp        smallint              │  ┆  │
                  │                             │ UNIQUE (name, fed_world)           │  ┆  │
                  │                             └────────────────────────┬───────────┘  ┆  │
                  │                                                      │              ┆  │
                  │                                                      │ N : 1        ┆  │
                  │                                                      ▼              ┆  │
                  │                             ┌────────────────────────┴───────────┐  ┆  │
                  │                             │ discipline_family  (rodzina)       │  ┆  │
                  │                             ├────────────────────────────────────┤  ┆  │
                  │                             │ PK id                              │  ┆  │
                  │                             │    lp        smallint              │  ┆  │
                  │                             │    name      UNIQUE                │  ┆  │
                  │                             │    note                            │  ┆  │
                  │                             └────────────────────────────────────┘  ┆  │
                  │                                                                     ┆  │
                  │                             ┌────────────────────────────────────┐  ┆  │
                  │                             │ tag  (moje podziały)               │  ┆  │
                  │                             ├────────────────────────────────────┤  ┆  │
                  │                             │ PK applies_to  applies_to          │◄┄┘  │
                  │                             │ PK code        varchar(3)          │◄┄┐  │
                  │                             │    short, note                     │  ┆  │
                  ▼                             └────────────────────────────────────┘  ┆  │
  ┌───────────────┴────────────────┐                                                    ┆  │
  │ country                        │                                                    ┆  │
  ├────────────────────────────────┤                                                    ┆  │
  │ PK id                          │◄───────────────────────────────────────────────────┼──┘
  │    continent  region           │                                                    ┆
  │    name       UNIQUE           │                                                    ┆
  │    path_flag, part_of          │                                                    ┆
  │    status, note                │                                                    ┆
  │ FK parent_id → country.id      │                                                    ┆
  │    tags       varchar(3)[] ┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┘
  │    fed_olympic, fed_football,  │
  │    fed_athletic, fed_other,    │
  │    fed_note                    │
  │    ioc_code   varchar(3)       │
  │    fifa_code  varchar(3)       │
  │    code       varchar(3)       │
  └────────────────────────────────┘

  ───►  klucz obcy (FK) → klucz główny (PK)
  ┄┄►  powiązanie logiczne bez FK: elementy tablicy tags = tag.code
       (applies_to = 'DISCIPLINE_EVENT' albo 'COUNTRY')
```
