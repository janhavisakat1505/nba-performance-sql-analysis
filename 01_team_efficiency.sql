SELECT 
    t.city,
    t.team_name,
    t.conference,
    SUM(g.assists) AS total_assists,
    SUM(g.turnovers) AS total_turnovers,
    ROUND(CAST(SUM(g.assists) AS FLOAT) / SUM(g.turnovers), 2) AS ast_to_tov_ratio
FROM nba_games_log g
JOIN nba_teams t ON g.team_id = t.team_id
GROUP BY t.city, t.team_name, t.conference
ORDER BY ast_to_tov_ratio DESC;
