create database netflix_2025_db;
use netflix_2025_db;
create table users(user_id integer primary key,name varchar(20),country varchar(20),email varchar(30) unique key,plan_type varchar(12),signup_date date);
create table movies(movie_id integer primary key,title varchar(50), genre varchar(20), release_year int check(release_year=2025), langauge varchar(25), duration_munites time, rating float check(rating<=10),industry varchar(20));

INSERT INTO movies (
    movie_id, title, genre, release_year, langauge,
    duration_munites, rating,industry
) VALUES
(1, 'Baaghi 4', 'Action', 2025, 'Hindi', 142, 7.4, 'Bollywood'),

(2, 'Alpha', 'Action/Thriller', 2025, 'Hindi', 138, 7.1, 'Bollywood'),

(3, 'Anaconda', 'Horror/Adventure', 2025, 'English', 128, 6.6, 'Hollywood'),

(4, 'Smile 2', 'Horror', 2025, 'English', 121, 7.5, 'Hollywood'),

(5, 'M3GAN 2.0', 'Horror/Thriller', 2025, 'English', 115, 6.9, 'Hollywood'),

(6, 'The Black Phone 2', 'Horror', 2025, 'English', 118, 7.3, 'Hollywood'),

(7, 'How to Train Your Dragon', 'Fantasy/Adventure', 2025, 'English', 145, 8.1, 'Hollywood'),

(8, 'Moana 2', 'Animation', 2025, 'English', 112, 8.0, 'Disney'),

(9, 'Zootopia 2', 'Animation', 2025, 'English', 110, 8.2, 'Disney'),

(10, 'The Mandalorian & Grogu', 'Sci-Fi', 2025, 'English', 134, 7.9, 'Disney'),

(11, 'Super Mario Bros. Movie 2', 'Animation', 2025, 'English', 119, 7.6, 'Universal'),

(12, 'Toy Story 5', 'Animation', 2025, 'English', 108, 7.8, 'Disney'),

(13, 'Spider-Man 4', 'Action/Superhero', 2025, 'English', 141, 8.4, 'Marvel'),

(14, 'Fast & Furious 11', 'Action', 2025, 'English', 150, 6.8, 'Universal'),

(15, 'Tron: Ares', 'Sci-Fi', 2025, 'English', 127, 7.2, 'Disney'),

(16, 'Sonic the Hedgehog 3', 'Animation/Action', 2025, 'English', 124, 7.7, 'Paramount'),

(17, 'Minecraft: The Movie', 'Adventure/Family', 2025, 'English', 118, 7.1, 'Warner Bros'),

(18, 'Captain America: Brave New World', 'Superhero', 2025, 'English', 149, 7.3, 'Marvel'),

(19, 'Thunderbolts*', 'Superhero', 2025, 'English', 129, 7.0, 'Marvel'),

(20, 'Jurassic World 4', 'Sci-Fi/Adventure', 2025, 'English', 146, 7.8, 'Universal');


INSERT INTO users (
    user_id, name, country, email, plan_type, signup_date
) VALUES
(1, 'Arjun Mehta', 'India', 'arjunm@gmail.com', 'Premium', '2024-11-12'),
(2, 'Priya Sharma', 'India', 'priya.sharma@gmail.com', 'Standard', '2023-10-05'),
(3, 'Rahul Verma', 'India', 'rahulv@gmail.com', 'Basic', '2024-02-19'),
(4, 'Sarah Jones', 'USA', 'sarahj@gmail.com', 'Premium', '2023-09-11'),
(5, 'David Miller', 'USA', 'davidmiller@gmail.com', 'Basic', '2022-12-15'),
(6, 'Emily Carter', 'UK', 'emilyc@gmail.com', 'Standard', '2023-07-22'),
(7, 'Daniel Scott', 'UK', 'dscott@gmail.com', 'Premium', '2023-05-30'),
(8, 'Aisha Khan', 'UAE', 'aishakhan@gmail.com', 'Standard', '2024-01-04'),
(9, 'Ahmed Ali', 'UAE', 'ahmed.ali@gmail.com', 'Basic', '2023-03-07'),
(10, 'Maria Garcia', 'Spain', 'mariags@gmail.com', 'Premium', '2024-05-14'),
(11, 'Carlos Ruiz', 'Spain', 'carlosr@gmail.com', 'Standard', '2022-11-29'),
(12, 'Riya Patel', 'India', 'riyapatel@gmail.com', 'Basic', '2024-06-10'),
(13, 'Kevin Brown', 'USA', 'kevinb@gmail.com', 'Standard', '2023-08-18'),
(14, 'Olivia White', 'UK', 'oliviaw@gmail.com', 'Premium', '2022-09-01'),
(15, 'Harsh Gupta', 'India', 'harshg@gmail.com', 'Standard', '2024-03-26'),
(16, 'Kunal Singh', 'India', 'kunalsingh@gmail.com', 'Premium', '2024-08-19'),
(17, 'Chloe Evans', 'Australia', 'chloeev@gmail.com', 'Basic', '2023-12-21'),
(18, 'Liam Wilson', 'Australia', 'liamw@gmail.com', 'Standard', '2022-10-09'),
(19, 'Emma Taylor', 'Canada', 'emmat@gmail.com', 'Premium', '2024-09-16'),
(20, 'Noah Brown', 'Canada', 'noahb@gmail.com', 'Basic', '2023-11-03'),
(21, 'Arnav Rao', 'India', 'arnavr@gmail.com', 'Standard', '2024-07-13'),
(22, 'Meera Nair', 'India', 'meeranair@gmail.com', 'Premium', '2023-04-17'),
(23, 'Vivek Pillai', 'India', 'vivekp@gmail.com', 'Basic', '2024-02-28'),
(24, 'Jason Lee', 'Singapore', 'jasonlee@gmail.com', 'Premium', '2023-06-25'),
(25, 'Hannah Kim', 'South Korea', 'hannahk@gmail.com', 'Standard', '2024-04-02');

-- Show all movies released in 2025.
select title from movies where release_year=2025;

-- Display all users who joined Netflix in 2024.
select name from users where year(signup_date)="2024";

-- Show all Animation movies.
select title from movies where genre="animation";

-- Display all users from India.
select *from users where country="india";

-- Show all movies from Disney.
select * from movies where industry="disney";


-- Find movies with rating above 7.5.
select *from movies where rating>7.5; 


-- Show all horror movies.
 select *from movies where genre="horror";

-- Find all Premium plan users.
select *from users where plan_type="premium";

-- Show movies longer than 130 minutes.
select *from movies where duration_munites>130;


-- Display movies whose language is English.
select *from movies where langauge="english";

-- List movies in descending order of rating.
select *from movies 
order by rating desc;

-- List users in order of their signup date (newest first).
select *from users 
order by signup_date desc;

-- Show the top 5 longest movies.
select *from movies
order by duration_munites desc
limit 5;

-- Show all movies whose title starts with “S”.
select *from movies 
where title like "s%";

-- Find all users whose email ends with “gmail.com”.
select *from users where email like "%gmail.com";

-- Display movies containing the word “Man”.
select *from movies where title like "%man%";

-- Count how many movies each industry has released.
select industry,count(*) as total_movies from movies group by industry;

-- Find the average movie rating for each genre.
select genre,round(avg(rating),2) as average from movies group by genre;

-- Count how many users are in each plan_type.
select plan_type,count(*) as total_users from users group by plan_type;
  
-- Count number of users per country.
select country,count(*) as total_mem from users group by country;


