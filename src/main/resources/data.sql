INSERT INTO movies (title, duration, genre, release_date, rating)
SELECT sample.title, sample.duration, sample.genre, sample.release_date, sample.rating
FROM (VALUES
    ('The Shawshank Redemption', 142, 'Drama', DATE '1994-09-23', 9.30),
    ('The Godfather', 175, 'Crime', DATE '1972-03-24', 9.20),
    ('The Dark Knight', 152, 'Action', DATE '2008-07-18', 9.00),
    ('Pulp Fiction', 154, 'Crime', DATE '1994-10-14', 8.90),
    ('Forrest Gump', 142, 'Drama', DATE '1994-07-06', 8.80),
    ('The Matrix', 136, 'Science Fiction', DATE '1999-03-31', 8.70),
    ('Spirited Away', 125, 'Animation', DATE '2001-07-20', 8.60),
    ('Interstellar', 169, 'Science Fiction', DATE '2014-11-07', 8.70),
    ('Parasite', 132, 'Thriller', DATE '2019-05-30', 8.50),
    ('The Grand Budapest Hotel', 99, 'Comedy', DATE '2014-03-28', 8.10)
) AS sample(title, duration, genre, release_date, rating)
WHERE NOT EXISTS (
    SELECT 1
    FROM movies existing
    WHERE existing.title = sample.title
);