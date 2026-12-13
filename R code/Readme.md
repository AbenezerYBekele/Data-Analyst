# R Analysis (Tidyverse)

Two end-to-end data cleaning and exploratory analyses written with the tidyverse and the native pipe (`|>`).

| Project | Script | Data | Records |
|---|---|---|---|
| Washington State Art Collection | [`Washington_Art ( R code).R`](Washington_Art%20(%20R%20code).R) | `Washington_s_State_Art_Collection_2023-10-28.csv` (included) | 5,057 |
| Minneapolis Active Rental Licenses | [`rentalLicenses.R`](rentalLicenses.R) | Minneapolis Open Data (see note below) | n/a |

**Libraries:** `readr`, `dplyr`, `stringr`, `lubridate`, `ggplot2` (via `tidyverse`), `janitor`

---

## 1. Washington State Art Collection

### Project Summary
Cleans and profiles the public State of Washington art-collection register (artist, site, city, type, materials, year made) and answers "what does the collection contain, and when was it made?".

### Workflow
1. **Ingest and inspect:** `read_csv()`, `glimpse()`.
2. **Standardize:** `janitor::clean_names()` to snake_case; keep only the 7 analysis columns with `select()`.
3. **Quality checks:** `get_dupes()` to find duplicates, then `distinct()` to remove them (the raw file contains an exact duplicate row, and `artwork_id` is unique for 5,054 of the 5,057 records, so the checks are worthwhile).
4. **Text cleaning:** removed stray double quotes from titles with `gsub()`.
5. **Feature engineering:** extracted `year_made` from a messy free-text date field with `stringr::str_sub()` and turned the literal string `"Date"` into `NA` with `na_if()`; added `title_length` with `str_length()`.
6. **Aggregation:** `group_by()` / `summarize()` / `arrange()` / `tabyl()` for counts and percentages by art type, material and year.
7. **Visualization (`ggplot2`):** horizontal bar chart of art types, dashed line chart of artworks per year, bar chart of mean title length by type.

### Key Findings (computed from the included CSV)
- **Sculpture (1,678) and Painting (1,549)** are the two largest art types, together about 64% of the 5,057 records; Prints (690) and Photographs (669) follow.
- Works dated in the data span **1930 to 2023**, with a production peak in the early 1990s (1994 has the most dated works, 249).
- The most common materials are **oil paint on canvas (255)** and **gelatin silver prints (182)**.
- The register covers 249 cities and 1,060 art sites.

### Run it
```r
install.packages(c("tidyverse", "janitor"))
setwd("R code")   # folder that holds the CSV
source("Washington_Art ( R code).R")
```

---

## 2. Minneapolis Active Rental Licenses

### Project Summary
Analyzes the city's active rental-license register to show how licensing volume has grown and where rental properties concentrate.

### Workflow
- **Clean:** `clean_names()`, column selection, `get_dupes()` / `distinct()`.
- **Date engineering with `lubridate`:** parsed `issue_date` and `expiration_date` with `ymd_hms()`, computed license duration in days with `difftime()`, and derived year, month, day and weekday-of-issue.
- **Segmentation:** short-term rental counts (`short_term_rental == "Yes"`) by owner city; licensed properties by community.
- **Visualization:** ranked bar chart of properties by community; dashed time-series line chart of license applications per year.

### Data note
`Minneapolis Active Rental Licenses.csv` in this folder is an empty placeholder (2 bytes). To run the script, download the current *Active Rental Licenses* export from the City of Minneapolis Open Data portal and save it under that file name. Findings are intentionally not listed here because they depend on the export date.

---

## Skills Demonstrated

- Data cleaning and validation: standardizing names, de-duplication, text and date parsing, missing-value handling
- Feature engineering from messy strings and timestamps
- Split-apply-combine analysis with `dplyr`
- Publication-style charts with `ggplot2` (titles, captions, sources, flipped axes)
- Reproducible, pipe-based scripting
