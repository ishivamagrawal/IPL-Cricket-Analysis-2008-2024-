DROP TABLE IF EXISTS matches;

CREATE TABLE matches (
  id INTEGER,
  season TEXT,
  city TEXT,
  date TEXT,
  team1 TEXT,
  team2 TEXT,
  toss_winner TEXT,
  toss_decision TEXT,
  winner TEXT,
  player_of_match TEXT,
  venue TEXT,
  result_margin	INT,
  target_runs INT,
  umpire1 TEXT,
  umpire2 TEXT
);

DROP TABLE IF EXISTS deliveries;

CREATE TABLE deliveries (
  match_id INTEGER,
  inning INTEGER,
  batting_team TEXT,
  bowling_team TEXT,
  batsman TEXT,
  bowler TEXT,
  batsman_runs INTEGER,
  extras_runs INTEGER,
  total_runs INTEGER,
  is_wicket INTEGER,
  dismissal_kind TEXT
);

COPY matches(id,season,city,date,player_of_match,venue,team1,team2,toss_winner,toss_decision,winner,result_margin,target_runs,umpire1,umpire2)
FROM 'D:\Downloads\Sports-Analytics--IPL-Dataset-By-SQL--main\Sports-Analytics--IPL-Dataset-By-SQL--main\archive (1)\matches1.csv'
CSV HEADER;

COPY deliveries(match_id,inning,batting_team,bowling_team,batsman,bowler,batsman_runs,extras_runs,total_runs,is_wicket,dismissal_kind)
FROM 'D:\Downloads\Sports-Analytics--IPL-Dataset-By-SQL--main\Sports-Analytics--IPL-Dataset-By-SQL--main\archive (1)\deliveries1.csv'
CSV HEADER;

SELECT * FROM matches;
SELECT * FROM deliveries;

-- Q1: Most successful teams by wins
SELECT winner AS team,
       COUNT(*) AS total_wins
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY total_wins DESC
LIMIT 10;

-- Q2: Does winning toss help win the match?
SELECT COUNT(*) AS total_matches,
   SUM(CASE WHEN toss_winner= winner THEN 1 ELSE 0 END) AS toss_winner_won,
   ROUND(100.0* SUM(CASE WHEN toss_winner= winner THEN 1 ELSE 0 END)/ COUNT(*), 2) AS win_per
FROM matches
WHERE winner IS NOT NULL;

-- Q3: Field first or bat first — which wins more?
SELECT toss_decision,
       COUNT(*) AS times_chosen,
       SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) AS toss_won,
       ROUND(100.0* SUM(CASE WHEN toss_winner= winner THEN 1 ELSE 0 END)/ COUNT(*), 2) AS win_per
FROM matches
WHERE winner IS NOT NULL
GROUP BY toss_decision;

-- Q4: Top 10 run scorers of all time
SELECT batsman,
	   SUM(batsman_runs) AS total_runs,
	   COUNT(DISTINCT match_id) AS matches_played,
	   ROUND(AVG(batsman_runs),2) AS avg_runs_per_ball
FROM deliveries
GROUP BY batsman
ORDER BY total_runs DESC
LIMIT 10;

-- Q5: Top 10 wicket takers of all time
SELECT bowler,
       COUNT(*) AS total_wickets,
	   COUNT(DISTINCT match_id) AS matches_played
FROM deliveries
WHERE is_wicket= 1 AND
      dismissal_kind NOT IN ('run out', 'retired hurt', 'obstructing the field')
GROUP BY bowler
ORDER BY total_wickets DESC
LIMIT 10;
	   
-- Q6: Most Player of the Match awards   
SELECT player_of_match,
       COUNT(*) AS awards
FROM matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY awards DESC
LIMIT 10;

-- Q7: Most matches hosted by venue
SELECT city,venue, COUNT(*) AS matches_hosted
FROM matches
GROUP BY city, venue
ORDER BY matches_hosted DESC
LIMIT 10;

-- Q8: Season-wise total runs scored (batting trends over years)
SELECT m.season,
       SUM(d.total_runs) AS total_runs,
	   COUNT(DISTINCT m.id) AS total_matches,
	   ROUND(AVG(d.total_runs), 2) AS avg_runs_per_ball
FROM matches m
JOIN deliveries d ON m.id = d.match_id
GROUP BY m.season
ORDER BY m.season;

-- Q9: Best bowling economy (min 100 overs bowled)
SELECT bowler,
       SUM(total_runs) AS runs_given,
       COUNT(*) / 6 AS overs_bowled,
       ROUND(SUM(total_runs) * 6.0 / COUNT(*), 2) AS economy
FROM deliveries
GROUP BY bowler
HAVING COUNT(*) >= 600  -- 100 overs = 600 balls
ORDER BY economy ASC
LIMIT 10;

-- Q10: Highest team totals in a single innings
SELECT match_id, batting_team, inning,
       SUM(total_runs) AS team_total
FROM deliveries
GROUP BY match_id, batting_team, inning
ORDER BY team_total DESC
LIMIT 10;

--Q11: Which umpire has officiated the most matches?
SELECT umpire1, 
       COUNT(*) AS total_matches
FROM matches
GROUP BY umpire1
ORDER BY total_matches DESC
LIMIT 10;








