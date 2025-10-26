
/* 1) DROP & CREATE DATABASE */
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'MovieDB')
BEGIN
    ALTER DATABASE MovieDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MovieDB;
END
GO

CREATE DATABASE MovieDB;
GO

USE MovieDB;
GO

/* 2) Create tables */

/* Genres table (optional normalization) */
CREATE TABLE dbo.Genres (
    GenreID INT IDENTITY(1,1) PRIMARY KEY,
    GenreName NVARCHAR(100) NOT NULL UNIQUE
);
GO

/* Users */
CREATE TABLE dbo.Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(200) NOT NULL,
    Email NVARCHAR(200) NOT NULL UNIQUE,
    IsActive BIT NOT NULL DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

/* Movies (includes films and series) */
CREATE TABLE dbo.Movies (
    MovieID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(300) NOT NULL,
    [Year] SMALLINT NOT NULL,
    GenreID INT NOT NULL,
    [Type] NVARCHAR(50) NOT NULL, -- 'Movie' or 'Series'
    DurationMinutes INT NULL,      -- for movies (nullable for series)
    Seasons INT NULL,              -- for series (nullable for movies)
    Description NVARCHAR(MAX) NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_Movies_Genres FOREIGN KEY (GenreID) REFERENCES dbo.Genres(GenreID)
        ON UPDATE CASCADE ON DELETE NO ACTION
);
GO

/* UserMovies: which user watched which movie/series */
CREATE TABLE dbo.UserMovies (
    UserMovieID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    MovieID INT NOT NULL,
    WatchDate DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_UserMovies_Users FOREIGN KEY (UserID) REFERENCES dbo.Users(UserID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT FK_UserMovies_Movies FOREIGN KEY (MovieID) REFERENCES dbo.Movies(MovieID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
GO

/* 3) Insert genres (sample set) */
INSERT INTO dbo.Genres (GenreName) VALUES
('Action'), ('Adventure'), ('Animation'), ('Comedy'), ('Drama'),
('Horror'), ('Sci-Fi'), ('Thriller'), ('Fantasy'), ('Crime');
GO

/* 4) Insert 30 movies/series (titles sourced from 2025 release lists). 
   Year set to 2025 for all. Genres and types chosen illustratively. 
   Source for title list: Wikipedia - List of American films of 2025. */
INSERT INTO dbo.Movies (Title, [Year], GenreID, [Type], DurationMinutes, Seasons, Description) VALUES
('A Minecraft Movie', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Animation'), 'Movie', 95, NULL, 'Family/animation based on the videogame.'),
('Lilo & Stitch', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Adventure'), 'Movie', 105, NULL, 'Live-action adaptation / family film.'),
('Superman', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 130, NULL, 'Superhero blockbuster.'),
('Jurassic World: Rebirth', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Adventure'), 'Movie', 125, NULL, 'Dinosaur action-adventure.'),
('Sinners', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Drama'), 'Movie', 115, NULL, 'Drama feature.'),
('The Fantastic Four: First Steps', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 118, NULL, 'Superhero origin story.'),
('How to Train Your Dragon (Live Action)', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Fantasy'), 'Movie', 120, NULL, 'Live action adaptation.'),
('Captain America: Brave New World', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 135, NULL, 'Marvel Studios entry.'),
('Mission: Impossible - The Final Reckoning', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 145, NULL, 'Tom Cruise action sequel.'),
('Thunderbolts', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 125, NULL, 'Superhero team movie.'),
('The Conjuring: Last Rites', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Horror'), 'Movie', 105, NULL, 'Horror franchise entry.'),
('The Thursday Murder Club', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Comedy'), 'Movie', 110, NULL, 'Mystery-comedy feature.'),
('Ballerina', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 125, NULL, 'Action-thriller (Luc Besson related title).'),
('F1: The Movie', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 100, NULL, 'Sports/action documentary-feature.'),
('The Accountant 2', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Thriller'), 'Movie', 118, NULL, 'Crime-thriller sequel.'),
('Afterburn', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 110, NULL, 'Post-apocalyptic action.'),
('The Bad Guys 2', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Animation'), 'Movie', 100, NULL, 'Animated family sequel.'),
('Predator: Killer of Killers', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Sci-Fi'), 'Movie', 105, NULL, 'Animated/feature in Predator franchise.'),
('Trust', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Thriller'), 'Movie', 105, NULL, 'Remote-cabin survival thriller.'),
('War of the Worlds (reimagining)', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Sci-Fi'), 'Movie', 130, NULL, 'Reimagined adaptation.'),
('Fallout', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Sci-Fi'), 'Series', NULL, 1, 'Amazon Prime adaptation of the video game.'),
('Only Murders in the Building (Season 5)', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Comedy'), 'Series', NULL, 1, 'Return season of the Hulu mystery-comedy.'),
('Severance (Season 2)', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Drama'), 'Series', NULL, 1, 'Apple TV+ Season 2.'),
('Osiris', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Sci-Fi'), 'Movie', 115, NULL, 'Sci-fi action (theatrical).'),
('Lurker', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Horror'), 'Movie', 95, NULL, 'Indie horror.'),
('The Ruse', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Horror'), 'Movie', 102, NULL, 'Haunted-house horror.'),
('My Oxford Year', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Drama'), 'Movie', 105, NULL, 'Netflix romance/drama.'),
('Hurry Up Tomorrow', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Thriller'), 'Movie', 110, NULL, 'Thriller release.'),
('Ice Cube & Eva Longoria: War of the Worlds (Prime Video)', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Sci-Fi'), 'Movie', 125, NULL, 'Prime Video release.'),
('The Unholy Trinity', 2025, (SELECT GenreID FROM dbo.Genres WHERE GenreName='Action'), 'Movie', 108, NULL, 'Action-western feature.');
GO

/* 5) Insert sample users */
INSERT INTO dbo.Users (FullName, Email, IsActive) VALUES
('Ali Rezaei', 'ali.rezaei@gmail.com', 1),
('Sara Mohammadi', 'sara.m@yahoo.com', 1),
('Omid Karimi', 'omid.karimi@gmail.com', 1),
('Neda Azizi', 'neda.azizi@gmail.com', 0),
('Mina Hosseini', 'mina.hosseini@yahoo.com', 1),
('Hossein Rahimi', 'hossein.rahimi@yahoo.com', 0),
('Parisa Tavakoli', 'parisa.tavakoli@gmail.com', 1),
('Reza Ahmadi', 'reza.ahmadi@yahoo.com', 1),
('Leila Kiani', 'leila.kiani@gmail.com', 1),
('Mehdi Farzan', 'mehdi.farzan@yahoo.com', 1);
GO

/* 6) Insert sample UserMovies (who watched what) */
INSERT INTO dbo.UserMovies (UserID, MovieID, WatchDate) VALUES
(1, 1, '2025-06-01'),
(1, 3, '2025-06-03'),
(1, 8, '2025-06-05'),
(1, 21, '2025-05-20'),
(2, 2, '2025-06-02'),
(2, 3, '2025-06-05'),
(2, 11, '2025-06-20'),
(3, 3, '2025-06-04'),
(3, 9, '2025-07-01'),
(3, 10, '2025-07-05'),
(5, 1, '2025-06-20'),
(5, 17, '2025-07-10'),
(6, 4, '2025-06-15'),
(6, 3, '2025-06-16'),
(7, 21, '2025-05-22'),
(7, 22, '2025-06-10'),
(8, 3, '2025-06-07'),
(8, 9, '2025-06-29'),
(9, 11, '2025-07-02'),
(9, 12, '2025-07-03'),
(10, 2, '2025-07-04');
GO

/* 7) Indexes */
CREATE INDEX IX_UserMovies_MovieID ON dbo.UserMovies(MovieID);
CREATE INDEX IX_UserMovies_UserID ON dbo.UserMovies(UserID);
GO

/* Sample queries */
-- Movies with zero views
SELECT m.MovieID, m.Title, m.[Year], g.GenreName, m.[Type]
FROM dbo.Movies m
LEFT JOIN dbo.UserMovies um ON m.MovieID = um.MovieID
LEFT JOIN dbo.Genres g ON m.GenreID = g.GenreID
WHERE um.UserMovieID IS NULL
ORDER BY m.Title;

-- Users with more than one watched movie
SELECT u.UserID, u.FullName, u.Email, COUNT(um.UserMovieID) AS WatchedCount
FROM dbo.Users u
JOIN dbo.UserMovies um ON u.UserID = um.UserID
GROUP BY u.UserID, u.FullName, u.Email
HAVING COUNT(um.UserMovieID) > 1
ORDER BY WatchedCount DESC;

-- Top 3 movies by views
SELECT TOP (3) m.MovieID, m.Title, COUNT(um.UserMovieID) AS Views
FROM dbo.Movies m
JOIN dbo.UserMovies um ON m.MovieID = um.MovieID
GROUP BY m.MovieID, m.Title
ORDER BY Views DESC, m.Title;

-- Most viewed genre
SELECT TOP (1) g.GenreName, COUNT(um.UserMovieID) AS TotalViews
FROM dbo.Genres g
JOIN dbo.Movies m ON g.GenreID = m.GenreID
JOIN dbo.UserMovies um ON m.MovieID = um.MovieID
GROUP BY g.GenreName
ORDER BY TotalViews DESC;

-- Delete all series in a genre (Horror)
DELETE m
FROM dbo.Movies m
JOIN dbo.Genres g ON m.GenreID = g.GenreID
WHERE m.[Type] = 'Series' AND g.GenreName = 'Horror';

-- Activate all inactive users
UPDATE dbo.Users
SET IsActive = 1
WHERE IsActive = 0;

-- Extra: Count active/inactive
SELECT IsActive, COUNT(*) AS CountUsers FROM dbo.Users GROUP BY IsActive;

-- End of script