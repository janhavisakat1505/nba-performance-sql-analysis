SELECT 
    g.player_name,
    t.team_name,
    g.location,
    g.points,
    g.minutes,
    ROUND(CAST(g.points AS FLOAT) / g.minutes, 2) AS pts_per_min,
    CASE 
        WHEN g.points >= 30 THEN '30+ Elite Scorer'
        WHEN g.points >= 20 THEN '20-29 Primary Option'
        ELSE 'Role Contributor'
    END AS scoring_tier
FROM nba_games_log g
JOIN nba_teams t ON g.team_id = t.team_id
ORDER BY g.points DESC, pts_per_min DESC;
