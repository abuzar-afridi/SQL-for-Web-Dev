CREATE DATABASE IF NOT EXISTS instagram; -- create instagram data base if its not already exist

USE instagram;

CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    followers INT DEFAULT 0,
    following INT DEFAULT 0,
    caption VARCHAR(2200),
    age INT,
    CONSTRAINT age_check CHECK (age >= 15)
);

-- TRUNCATE TABLE users; -- empty the whole table

INSERT INTO users 
(id, name, username, email, age, followers, following, caption) 
VALUES 
(101, 'Abuzar Afrid', 'afridi2211', 'abuzarafridi@gmail.com', 19, 50, 55, 'This is Caption 01'),
(102, 'Israr Afridi', 'israr2211', 'israrafridi@gmail.com', 18, 45, 50, 'This is Caption 02'),
(103, 'Salman Afrid', 'salman2211', 'salmanafridi@gmail.com', 19, 22, 11, 'This is Caption 03');

SELECT id, name, username, email, age FROM users;
SELECT * FROM users;
SELECT DISTINCT age FROM users; -- select unique age and if thier is a duplicated age it will print only one of them


CREATE TABLE post(
	id INT,
    content VARCHAR(2200),
    likes INT DEFAULT 0,
    user_ID INT,
    FOREIGN KEY (user_ID) REFERENCES users(id),
    PRIMARY KEY (id)
);
INSERT INTO post
(id, content, user_ID)
VALUES
(201, 'This is content 01', 102);
SELECT * FROM post;

-- drop table post;
-- drop table users;

