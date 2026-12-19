# 🏀 NBA Player & Team Performance Analysis (SQL)

## 📌 Project Overview
An end-to-end relational SQL project analyzing NBA player game logs and team efficiency metrics. Built to demonstrate core Data Analyst SQL competencies—including relational joins, conditional bucketing, rate normalization, Common Table Expressions (CTEs), and window functions—applied to sports performance data.

## 🗂️ Repository Structure
* `00_schema_and_data.sql` — Database schema (`nba_teams`, `nba_games_log`) and sample match dataset
* `01_team_efficiency.sql` / `.csv` — Team assist-to-turnover ratio analysis (`JOIN`, `GROUP BY`, `CAST`)
* `02_player_scoring_tiers.sql` / `.csv` — Scoring tier classification and points-per-minute rates (`CASE WHEN`)
* `03_home_away_splits.sql` / `.csv` — Conference-level Home vs. Away performance splits (`CTE`)
* `04_top_rebounder_by_team.sql` / `.csv` — Team rebounding leaders ranked via window functions (`RANK() OVER`)

---

## 🔍 Key Queries & Insights

### 1. Team Ball-Handling Efficiency (`01_team_efficiency.sql`)
Evaluates ball security and playmaking by calculating each team's Assist-to-Turnover ratio across logged games.
* **Key Insight:** **Denver Nuggets** led all teams with a **4.40** assist-to-turnover ratio (22 assists to 5 turnovers), followed by the **New York Knicks (4.00)**.

![Query 1 Output](query01_output.png.png)

### 2. Player Scoring Tiers & Pace Efficiency (`02_player_scoring_tiers.sql`)
Segments player performances into three scoring tiers (`30+ Elite Scorer`, `20-29 Primary Option`, `Role Contributor`) using `CASE WHEN` and normalizes output by minutes played.
* **Key Insight:** **Giannis Antetokounmpo** topped all performances with **33 points** at **0.97 points per minute**, while **Stephen Curry** and **Jalen Brunson** anchored the `20-29 Primary Option` tier at 29 points each.

![Query 2 Output](query2_output.png.png)

### 3. Home vs. Away Conference Splits (`03_home_away_splits.sql`)
Uses a Common Table Expression (`WITH`) to compare average points, rebounds, and assists across Eastern and Western Conference teams by venue.

![Query 3 Output](query3_output.png.png)

### 4. Team Rebounding Leaders (`04_top_rebounder_by_team.sql`)
Applies `RANK() OVER (PARTITION BY team_name ORDER BY SUM(rebounds) DESC)` to isolate each franchise's top rebounding contributor.

![Query 4 Output](query4_output.png.png)

---

## 🛠️ Tools Used
* **SQL (SQLite / MySQL)** — Relational querying, CTEs, Window Functions
* **CSV / Excel** — Structured output exports and data validation
