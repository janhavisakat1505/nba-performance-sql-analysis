-- ==========================================
-- NBA Performance Analysis: Schema & Dataset
-- ==========================================

-- 1. Create Teams Dimension Table
CREATE TABLE nba_teams (
    team_id INT PRIMARY KEY,
    city VARCHAR(50),
    team_name VARCHAR(50),
    conference VARCHAR(20)
);

-- 2. Create Player Game Logs Fact Table
CREATE TABLE nba_games_log (
    log_id INT PRIMARY KEY,
    team_id INT,
    player_name VARCHAR(50),
    location VARCHAR(10),
    minutes INT,
    points INT,
    rebounds INT,
    assists INT,
    turnovers INT,
    FOREIGN KEY (team_id) REFERENCES nba_teams(team_id)
);

-- 3. Insert Teams Data
INSERT INTO nba_teams (team_id, city, team_name, conference) VALUES
(1, 'Denver', 'Nuggets', 'West'),
(2, 'New York', 'Knicks', 'East'),
(3, 'Golden State', 'Warriors', 'West'),
(4, 'Milwaukee', 'Bucks', 'East'),
(5, 'Los Angeles', 'Lakers', 'West'),
(6, 'Boston', 'Celtics', 'East');

-- 4. Insert Player Game Logs Data
INSERT INTO nba_games_log (log_id, team_id, player_name, location, minutes, points, rebounds, assists, turnovers) VALUES
(101, 1, 'Nikola Jokic', 'Away', 39, 32, 14, 12, 3),
(102, 1, 'Jamal Murray', 'Home', 35, 24, 5, 10, 2),
(103, 2, 'Jalen Brunson', 'Home', 36, 29, 4, 11, 2),
(104, 2, 'Julius Randle', 'Away', 34, 22, 10, 5, 2),
(105, 3, 'Stephen Curry', 'Away', 36, 29, 6, 8, 3),
(106, 3, 'Draymond Green', 'Home', 32, 11, 9, 6, 3),
(107, 4, 'Giannis Antetokounmpo', 'Home', 34, 33, 13, 6, 3),
(108, 4, 'Damian Lillard', 'Away', 35, 25, 4, 7, 3),
(109, 5, 'LeBron James', 'Away', 38, 31, 9, 8, 4),
(110, 5, 'LeBron James', 'Home', 36, 28, 11, 9, 3),
(111, 6, 'Jayson Tatum', 'Home', 35, 30, 10, 5, 2),
(112, 6, 'Jayson Tatum', 'Away', 37, 27, 8, 4, 3);