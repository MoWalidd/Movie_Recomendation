-- Movie Recommendation System: sample dataset (50 movies, 2015-2025)
-- Run this whole script in MySQL Workbench.
CREATE DATABASE IF NOT EXISTS MovieRecommendationDB;
USE MovieRecommendationDB;

CREATE TABLE IF NOT EXISTS Movies (
    MovieID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL UNIQUE,
    ReleaseYear YEAR NOT NULL,
    Rating DECIMAL(3,1) NULL
);

CREATE TABLE IF NOT EXISTS Actors (
    ActorID INT AUTO_INCREMENT PRIMARY KEY,
    ActorName VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Genres (
    GenreID INT AUTO_INCREMENT PRIMARY KEY,
    GenreName VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS MovieActors (
    MovieID INT NOT NULL,
    ActorID INT NOT NULL,
    PRIMARY KEY (MovieID, ActorID),
    FOREIGN KEY (MovieID) REFERENCES Movies(MovieID),
    FOREIGN KEY (ActorID) REFERENCES Actors(ActorID)
);

CREATE TABLE IF NOT EXISTS MovieGenres (
    MovieID INT NOT NULL,
    GenreID INT NOT NULL,
    PRIMARY KEY (MovieID, GenreID),
    FOREIGN KEY (MovieID) REFERENCES Movies(MovieID),
    FOREIGN KEY (GenreID) REFERENCES Genres(GenreID)
);

-- Insert the 50 movies
INSERT IGNORE INTO Movies (Title, ReleaseYear) VALUES
('Mad Max: Fury Road', 2015),
('The Martian', 2015),
('Inside Out', 2015),
('Spotlight', 2015),
('Jurassic World', 2015),
('Arrival', 2016),
('La La Land', 2016),
('Zootopia', 2016),
('Doctor Strange', 2016),
('Deadpool', 2016),
('Get Out', 2017),
('Coco', 2017),
('Blade Runner 2049', 2017),
('Dunkirk', 2017),
('Wonder Woman', 2017),
('Black Panther', 2018),
('Avengers: Infinity War', 2018),
('Spider-Man: Into the Spider-Verse', 2018),
('A Quiet Place', 2018),
('Bohemian Rhapsody', 2018),
('Parasite', 2019),
('Joker', 2019),
('Avengers: Endgame', 2019),
('Knives Out', 2019),
('Toy Story 4', 2019),
('Soul', 2020),
('Tenet', 2020),
('The Trial of the Chicago 7', 2020),
('Wonder Woman 1984', 2020),
('Dune', 2021),
('No Time to Die', 2021),
('Encanto', 2021),
('Everything Everywhere All at Once', 2022),
('Top Gun: Maverick', 2022),
('The Batman', 2022),
('Avatar: The Way of Water', 2022),
('Oppenheimer', 2023),
('Barbie', 2023),
('Spider-Man: Across the Spider-Verse', 2023),
('Guardians of the Galaxy Vol. 3', 2023),
('Dune: Part Two', 2024),
('Inside Out 2', 2024),
('Deadpool & Wolverine', 2024),
('Godzilla x Kong: The New Empire', 2024),
('Sinners', 2025),
('Superman', 2025),
('The Fantastic Four: First Steps', 2025),
('Mission: Impossible - The Final Reckoning', 2025),
('Zootopia 2', 2025),
('How to Train Your Dragon', 2025);

-- Temporary staging tables make it easy to connect names to generated IDs.
DROP TEMPORARY TABLE IF EXISTS MovieActorSeed;
CREATE TEMPORARY TABLE MovieActorSeed (
    MovieTitle VARCHAR(200) NOT NULL,
    ActorName VARCHAR(150) NOT NULL
);
INSERT INTO MovieActorSeed (MovieTitle, ActorName) VALUES
('Mad Max: Fury Road', 'Tom Hardy'),
('Mad Max: Fury Road', 'Charlize Theron'),
('The Martian', 'Matt Damon'),
('The Martian', 'Jessica Chastain'),
('Inside Out', 'Amy Poehler'),
('Inside Out', 'Phyllis Smith'),
('Spotlight', 'Mark Ruffalo'),
('Spotlight', 'Michael Keaton'),
('Jurassic World', 'Chris Pratt'),
('Jurassic World', 'Bryce Dallas Howard'),
('Arrival', 'Amy Adams'),
('Arrival', 'Jeremy Renner'),
('La La Land', 'Ryan Gosling'),
('La La Land', 'Emma Stone'),
('Zootopia', 'Ginnifer Goodwin'),
('Zootopia', 'Jason Bateman'),
('Doctor Strange', 'Benedict Cumberbatch'),
('Doctor Strange', 'Chiwetel Ejiofor'),
('Deadpool', 'Ryan Reynolds'),
('Deadpool', 'Morena Baccarin'),
('Get Out', 'Daniel Kaluuya'),
('Get Out', 'Allison Williams'),
('Coco', 'Anthony Gonzalez'),
('Coco', 'Gael Garcia Bernal'),
('Blade Runner 2049', 'Ryan Gosling'),
('Blade Runner 2049', 'Harrison Ford'),
('Dunkirk', 'Fionn Whitehead'),
('Dunkirk', 'Tom Glynn-Carney'),
('Wonder Woman', 'Gal Gadot'),
('Wonder Woman', 'Chris Pine'),
('Black Panther', 'Chadwick Boseman'),
('Black Panther', 'Michael B. Jordan'),
('Avengers: Infinity War', 'Robert Downey Jr.'),
('Avengers: Infinity War', 'Chris Hemsworth'),
('Spider-Man: Into the Spider-Verse', 'Shameik Moore'),
('Spider-Man: Into the Spider-Verse', 'Jake Johnson'),
('A Quiet Place', 'Emily Blunt'),
('A Quiet Place', 'John Krasinski'),
('Bohemian Rhapsody', 'Rami Malek'),
('Bohemian Rhapsody', 'Lucy Boynton'),
('Parasite', 'Song Kang-ho'),
('Parasite', 'Lee Sun-kyun'),
('Joker', 'Joaquin Phoenix'),
('Joker', 'Robert De Niro'),
('Avengers: Endgame', 'Robert Downey Jr.'),
('Avengers: Endgame', 'Chris Evans'),
('Knives Out', 'Daniel Craig'),
('Knives Out', 'Ana de Armas'),
('Toy Story 4', 'Tom Hanks'),
('Toy Story 4', 'Tim Allen'),
('Soul', 'Jamie Foxx'),
('Soul', 'Tina Fey'),
('Tenet', 'John David Washington'),
('Tenet', 'Robert Pattinson'),
('The Trial of the Chicago 7', 'Eddie Redmayne'),
('The Trial of the Chicago 7', 'Sacha Baron Cohen'),
('Wonder Woman 1984', 'Gal Gadot'),
('Wonder Woman 1984', 'Chris Pine'),
('Dune', 'Timothee Chalamet'),
('Dune', 'Rebecca Ferguson'),
('No Time to Die', 'Daniel Craig'),
('No Time to Die', 'Rami Malek'),
('Encanto', 'Stephanie Beatriz'),
('Encanto', 'Maria Cecilia Botero'),
('Everything Everywhere All at Once', 'Michelle Yeoh'),
('Everything Everywhere All at Once', 'Stephanie Hsu'),
('Top Gun: Maverick', 'Tom Cruise'),
('Top Gun: Maverick', 'Miles Teller'),
('The Batman', 'Robert Pattinson'),
('The Batman', 'Zoe Kravitz'),
('Avatar: The Way of Water', 'Sam Worthington'),
('Avatar: The Way of Water', 'Zoe Saldana'),
('Oppenheimer', 'Cillian Murphy'),
('Oppenheimer', 'Emily Blunt'),
('Barbie', 'Margot Robbie'),
('Barbie', 'Ryan Gosling'),
('Spider-Man: Across the Spider-Verse', 'Shameik Moore'),
('Spider-Man: Across the Spider-Verse', 'Hailee Steinfeld'),
('Guardians of the Galaxy Vol. 3', 'Chris Pratt'),
('Guardians of the Galaxy Vol. 3', 'Zoe Saldana'),
('Dune: Part Two', 'Timothee Chalamet'),
('Dune: Part Two', 'Zendaya'),
('Inside Out 2', 'Amy Poehler'),
('Inside Out 2', 'Maya Hawke'),
('Deadpool & Wolverine', 'Ryan Reynolds'),
('Deadpool & Wolverine', 'Hugh Jackman'),
('Godzilla x Kong: The New Empire', 'Rebecca Hall'),
('Godzilla x Kong: The New Empire', 'Brian Tyree Henry'),
('Sinners', 'Michael B. Jordan'),
('Sinners', 'Hailee Steinfeld'),
('Superman', 'David Corenswet'),
('Superman', 'Rachel Brosnahan'),
('The Fantastic Four: First Steps', 'Pedro Pascal'),
('The Fantastic Four: First Steps', 'Vanessa Kirby'),
('Mission: Impossible - The Final Reckoning', 'Tom Cruise'),
('Mission: Impossible - The Final Reckoning', 'Hayley Atwell'),
('Zootopia 2', 'Ginnifer Goodwin'),
('Zootopia 2', 'Jason Bateman'),
('How to Train Your Dragon', 'Mason Thames'),
('How to Train Your Dragon', 'Nico Parker');

-- Add each actor once, even if they appear in multiple movies.
INSERT IGNORE INTO Actors (ActorName)
SELECT DISTINCT ActorName FROM MovieActorSeed;

-- Create movie-actor relationships using MovieID and ActorID.
INSERT IGNORE INTO MovieActors (MovieID, ActorID)
SELECT m.MovieID, a.ActorID
FROM MovieActorSeed s
JOIN Movies m ON m.Title = s.MovieTitle
JOIN Actors a ON a.ActorName = s.ActorName;

DROP TEMPORARY TABLE IF EXISTS MovieGenreSeed;
CREATE TEMPORARY TABLE MovieGenreSeed (
    MovieTitle VARCHAR(200) NOT NULL,
    GenreName VARCHAR(60) NOT NULL
);
INSERT INTO MovieGenreSeed (MovieTitle, GenreName) VALUES
('Mad Max: Fury Road', 'Action'),
('Mad Max: Fury Road', 'Adventure'),
('The Martian', 'Adventure'),
('The Martian', 'Sci-Fi'),
('Inside Out', 'Animation'),
('Inside Out', 'Family'),
('Spotlight', 'Drama'),
('Spotlight', 'History'),
('Jurassic World', 'Action'),
('Jurassic World', 'Adventure'),
('Arrival', 'Drama'),
('Arrival', 'Sci-Fi'),
('La La Land', 'Comedy'),
('La La Land', 'Drama'),
('Zootopia', 'Animation'),
('Zootopia', 'Comedy'),
('Doctor Strange', 'Action'),
('Doctor Strange', 'Fantasy'),
('Deadpool', 'Action'),
('Deadpool', 'Comedy'),
('Get Out', 'Horror'),
('Get Out', 'Thriller'),
('Coco', 'Animation'),
('Coco', 'Family'),
('Blade Runner 2049', 'Drama'),
('Blade Runner 2049', 'Sci-Fi'),
('Dunkirk', 'Action'),
('Dunkirk', 'Drama'),
('Wonder Woman', 'Action'),
('Wonder Woman', 'Fantasy'),
('Black Panther', 'Action'),
('Black Panther', 'Sci-Fi'),
('Avengers: Infinity War', 'Action'),
('Avengers: Infinity War', 'Adventure'),
('Spider-Man: Into the Spider-Verse', 'Action'),
('Spider-Man: Into the Spider-Verse', 'Animation'),
('A Quiet Place', 'Drama'),
('A Quiet Place', 'Horror'),
('Bohemian Rhapsody', 'Drama'),
('Bohemian Rhapsody', 'Music'),
('Parasite', 'Drama'),
('Parasite', 'Thriller'),
('Joker', 'Crime'),
('Joker', 'Drama'),
('Avengers: Endgame', 'Action'),
('Avengers: Endgame', 'Sci-Fi'),
('Knives Out', 'Comedy'),
('Knives Out', 'Mystery'),
('Toy Story 4', 'Adventure'),
('Toy Story 4', 'Animation'),
('Soul', 'Animation'),
('Soul', 'Family'),
('Tenet', 'Action'),
('Tenet', 'Sci-Fi'),
('The Trial of the Chicago 7', 'Drama'),
('The Trial of the Chicago 7', 'History'),
('Wonder Woman 1984', 'Action'),
('Wonder Woman 1984', 'Adventure'),
('Dune', 'Adventure'),
('Dune', 'Sci-Fi'),
('No Time to Die', 'Action'),
('No Time to Die', 'Thriller'),
('Encanto', 'Animation'),
('Encanto', 'Family'),
('Everything Everywhere All at Once', 'Action'),
('Everything Everywhere All at Once', 'Comedy'),
('Top Gun: Maverick', 'Action'),
('Top Gun: Maverick', 'Drama'),
('The Batman', 'Action'),
('The Batman', 'Crime'),
('Avatar: The Way of Water', 'Adventure'),
('Avatar: The Way of Water', 'Sci-Fi'),
('Oppenheimer', 'Drama'),
('Oppenheimer', 'History'),
('Barbie', 'Comedy'),
('Barbie', 'Fantasy'),
('Spider-Man: Across the Spider-Verse', 'Action'),
('Spider-Man: Across the Spider-Verse', 'Animation'),
('Guardians of the Galaxy Vol. 3', 'Action'),
('Guardians of the Galaxy Vol. 3', 'Sci-Fi'),
('Dune: Part Two', 'Adventure'),
('Dune: Part Two', 'Sci-Fi'),
('Inside Out 2', 'Animation'),
('Inside Out 2', 'Comedy'),
('Deadpool & Wolverine', 'Action'),
('Deadpool & Wolverine', 'Comedy'),
('Godzilla x Kong: The New Empire', 'Action'),
('Godzilla x Kong: The New Empire', 'Sci-Fi'),
('Sinners', 'Drama'),
('Sinners', 'Horror'),
('Superman', 'Action'),
('Superman', 'Adventure'),
('The Fantastic Four: First Steps', 'Action'),
('The Fantastic Four: First Steps', 'Sci-Fi'),
('Mission: Impossible - The Final Reckoning', 'Action'),
('Mission: Impossible - The Final Reckoning', 'Thriller'),
('Zootopia 2', 'Adventure'),
('Zootopia 2', 'Animation'),
('How to Train Your Dragon', 'Adventure'),
('How to Train Your Dragon', 'Fantasy');

-- Add each genre once.
INSERT IGNORE INTO Genres (GenreName)
SELECT DISTINCT GenreName FROM MovieGenreSeed;

-- Create movie-genre relationships using MovieID and GenreID.
INSERT IGNORE INTO MovieGenres (MovieID, GenreID)
SELECT m.MovieID, g.GenreID
FROM MovieGenreSeed s
JOIN Movies m ON m.Title = s.MovieTitle
JOIN Genres g ON g.GenreName = s.GenreName;

-- Check how many movies were inserted (should return 50).
SELECT COUNT(*) AS TotalMovies FROM Movies;

-- Example 1: search movies by genre (change 'Sci-Fi' to any genre).
SELECT DISTINCT m.MovieID, m.Title, m.ReleaseYear
FROM Movies m
JOIN MovieGenres mg ON mg.MovieID = m.MovieID
JOIN Genres g ON g.GenreID = mg.GenreID
WHERE g.GenreName = 'Sci-Fi'
ORDER BY m.ReleaseYear, m.Title;

-- Example 2: search movies by actor (change the actor name).
SELECT DISTINCT m.MovieID, m.Title, m.ReleaseYear
FROM Movies m
JOIN MovieActors ma ON ma.MovieID = m.MovieID
JOIN Actors a ON a.ActorID = ma.ActorID
WHERE a.ActorName = 'Tom Cruise'
ORDER BY m.ReleaseYear, m.Title;

-- Example 3: search by part of a movie title.
SELECT MovieID, Title, ReleaseYear
FROM Movies
WHERE Title LIKE '%Spider-Man%';
