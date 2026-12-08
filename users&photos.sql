CREATE TABLE users(
    id serial primary key,
    username varchar(50)
);

INSERT INTO users(username) VALUES
 ('john_doe'),
 ('jane_smith'),
 ('alice_jones'),
 ('nira2006'),
 ('bob_smith');

 SELECT * FROM users;

 CREATE TABLE photos(
    id serial primary key,
    url varchar(200),
    user_id integer references users(id)
 );

 INSERT into photos(url,user_id) values 
 ('https://example.com/photo1.jpg', 1),
 ('https://example.com/photo2.jpg', 3),
 ('https://example.com/photo3.jpg', 2),
 ('https://example.com/photo4.jpg', 2),
 ('https://example.com/photo5.jpg', 1);

SELECT * FROM photos;

select *FROM photos WHERE user_id = 2;

SELECT url,username from photos join users ON users.id=photos.user_id;

INSERT INTO PHOTOS(url,user_id) values
('https://example.com',null);

DROP TABLE photos;
CREATE TABLE photos (
id SERIAL PRIMARY KEY,
url VARCHAR(200),
user_id INTEGER REFERENCES users(id) ON DELETE CASCADE
);
 
INSERT INTO photos (url, user_id)
VALUES
('http:/one.jpg', 4),
('http:/two.jpg', 1),
('http:/25.jpg', 1),
('http:/36.jpg', 1),
('http:/754.jpg', 2),
('http:/35.jpg', 3),
('http:/256.jpg', 4);

DELETE FROM users WHERE id = 1;
SELECT * FROM photos;

DROP TABLE photos;
CREATE TABLE photos (
id SERIAL PRIMARY KEY,
url VARCHAR(200),
user_id INTEGER REFERENCES users(id) ON DELETE SET NULL
);
 
INSERT INTO photos (url, user_id)
VALUES
('http:/one.jpg', 4),
('http:/754.jpg', 2),
('http:/35.jpg', 3),
('http:/256.jpg', 4);

DELETE FROM USERS WHERE id=4; --should set user_id to null in photos table for the deleted user
SELECT * FROM photos; 

DROP TABLE photos;
DROP TABLE users;