WITH player_rebound_ranks AS (
    SELECT 
        t.team_name,
        g.player_name,
        SUM(g.rebounds) AS total_rebounds,
        ROUND(AVG(g.rebounds), 1) AS avg_rebounds,
        RANK() OVER (
            PARTITION BY t.team_name 
            ORDER BY SUM(g.rebounds) DESC
        ) AS team_reb_rank
    FROM nba_games_log g
    JOIN nba_teams t ON g.team_id = t.team_id
    GROUP BY t.team_name, g.player_name
)
SELECT 
    team_name,
    player_name,
    total_rebounds,
    avg_rebounds,
    team_reb_rank
FROM player_rebound_ranks
WHERE team_reb_rank = 1
ORDER BY total_rebounds DESC;