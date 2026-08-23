# IPL Sports Analytics — SQL Deep Dive

A SQL-based analysis of Indian Premier League (IPL) history, covering team performance, toss strategy, individual player records, bowling economy, and season-wise scoring trends — built from ball-by-ball delivery data and match-level results.

## Dataset

Two linked tables, loaded from `matches1.csv` (1,095 matches) and `deliveries1.csv` (260,920 ball-by-ball deliveries):

**matches**

| Column | Description |
|---|---|
| id | Unique match ID |
| season, city, date, venue | Match context |
| team1, team2 | Competing teams |
| toss_winner, toss_decision | Toss outcome and choice (bat/field) |
| winner, result_margin | Match result |
| player_of_match | Man of the Match |
| target_runs | Chase target |
| umpire1, umpire2 | Officiating umpires |

**deliveries**

| Column | Description |
|---|---|
| match_id, inning | Links to matches, innings number |
| batting_team, bowling_team | Teams involved in the delivery |
| batsman, bowler | Players involved |
| batsman_runs, extras_runs, total_runs | Runs breakdown |
| is_wicket, dismissal_kind | Wicket flag and type of dismissal |

## Approach

All analysis lives in `IPL_Analysis.sql`, run against PostgreSQL:

1. **Schema & load** — tables created and populated via `COPY` from the source CSVs.
2. **Team & toss analysis** — win counts by team, and whether winning the toss (and the bat/field decision made) correlates with match wins.
3. **Player records** — top run scorers and wicket takers aggregated across all deliveries, and most Player-of-the-Match awards.
4. **Venue & officiating** — matches hosted per venue and per umpire.
5. **Season trends** — total and average runs per season to trace how scoring has evolved.
6. **Bowling economy** — best economy rate among bowlers with a minimum 600 balls (100 overs) bowled, to ensure a meaningful sample size.
7. **Team totals** — highest single-innings team scores.

## Key Findings

**1. Mumbai Indians is the most successful IPL team of all time**, with **144 match wins** — narrowly ahead of Chennai Super Kings (138) and Kolkata Knight Riders (131). Royal Challengers Bangalore (116) and Rajasthan Royals (112) round out the top five.

**2. Winning the toss gives only a mild edge — the spoiler is correct.** Toss winners have gone on to win the match in **554 of 1,095 matches (50.59%)** — barely better than a coin flip. The toss *decision* matters more than the toss itself: teams that chose to **field first won 53.55%** of the time (377 of 704), compared to just **45.27%** for teams that chose to **bat first** (177 of 391) — suggesting chasing has historically been the stronger strategy.

**3. Virat Kohli is the all-time top run scorer with 8,014 runs**, comfortably ahead of Shikhar Dhawan (6,769) and Rohit Sharma (6,630). On the bowling side, **Yuzvendra Chahal is the all-time leading wicket-taker with 205 wickets**, just ahead of Piyush Chawla (192) and Dwayne Bravo (183).

**4. The best economy bowlers (minimum 600 balls bowled) are dominated by spinners and a few elite pacers.** Anil Kumble leads with an economy of **6.65 runs/over**, followed by Muttiah Muralitharan (6.70) and Sunil Narine (6.76). Dale Steyn (6.79) is the best-performing pace bowler in the qualifying list.

**5. 2024 is the highest-scoring season in IPL history**, with **25,971 total runs** scored across the season — narrowly ahead of 2023 (25,688) and 2022 (24,395). This continues a clear upward trend in scoring over the last three seasons compared to the league's earlier years (e.g., 2009 saw just 16,353 runs), reflecting IPL cricket's shift toward higher-scoring, batter-friendly play.

## Additional Insights

- **AB de Villiers has the most Player-of-the-Match awards (25)**, ahead of Chris Gayle (22) and Rohit Sharma (19) — notable given de Villiers doesn't lead in total runs, pointing to a high rate of match-defining innings.
- **Eden Gardens (Kolkata) has hosted the most matches (77)**, followed by Wankhede Stadium, Mumbai (73) and M. Chinnaswamy Stadium, Bangalore (65).
- **AK Chaudhary has stood as umpire1 in more matches (115) than any other official.**

## How to Run

1. Update the `COPY` file paths in `IPL_Analysis.sql` to point to your local copies of `matches1.csv` and `deliveries1.csv`.
2. Run the `CREATE TABLE` and `COPY` statements to load the data.
3. Execute queries Q1–Q11 sequentially to reproduce the findings above.

## Files

- `IPL_Analysis.sql` — full SQL script: schema, data load, and analytical queries.
- `matches1.csv` — match-level results dataset.
- `deliveries1.csv` — ball-by-ball delivery dataset.
