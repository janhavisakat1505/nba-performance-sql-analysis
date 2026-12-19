WITH location_summary AS (
    SELECT 
        t.conference,
        g.location,
        COUNT(*) AS games_logged,
        ROUND(AVG(g.points), 1) AS avg_points,
        ROUND(AVG(g.rebounds), 1) AS avg_rebounds,
        ROUND(AVG(g.assists), 1) AS avg_assists
    FROM nba_games_log g
    JOIN nba_teams t ON g.team_id = t.team_id
    GROUP BY t.conference, g.location
)
SELECT 
    conference,
    location,
    games_logged,
    avg_points,
    avg_rebounds,
    avg_assists
FROM location_summary
ORDER BY conference ASC, location DESC;
