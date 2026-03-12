INSERT INTO users (idAccount)
VALUES (1)
delete from likeCount where userId = 1 and postId =2
delete from posts where hashtagId = 13

SELECT * FROM likeCount
SELECT u.id as 'id', a.id as 'idAccount',u.img as 'img'  FROM users u join accounts a  on u.idAccount=a.id where a.fname like '%1%' or a.lname like '%1%' or a.username like '%1%'

SELECT count(lc.userId) as 'quantity',lc.postId as 'lcPostId', p.id as 'postId',p.img,p.descript,p.idUser as 'idUser',p.dateCreate,p.hashtagId,u.idAccount,u.img,a.fname,a.lname,a.username,a.email,a.password FROM posts p join likeCount lc on p.id=lc.postId JOIN users u ON p.idUser = u.id JOIN accounts a ON u.idAccount = a.id WHERE 1=1 group by lc.postId;

SELECT p.id as 'postId',p.img,p.descript,p.idUser as 'idUser',p.dateCreate,p.hashtagId,u.idAccount,u.img,a.fname,a.lname,a.username,a.email,a.password FROM posts p JOIN users u ON p.idUser = u.id JOIN accounts a ON u.idAccount = a.id WHERE 1=1  and a.fname like '%c%' or a.lname like '%c%' or a.username like '%c%';
SELECT COUNT(id) as 'quantity' FROM users
SELECT COUNT(idUser) as 'quantity' FROM bookmarks where idPost=2
SELECT userId FROM likeCount where postId=5
SELECT * FROM comments where post_id=5


IF NOT EXISTS (SELECT * FROM likeCount WHERE userId = 2 AND postId = 2)
BEGIN
    INSERT INTO likeCount (userId, postId) VALUES (2, 2);
END

INSERT INTO hashtag (value) VALUES ('Geopolitics');INSERT INTO hashtag (value) VALUES ('Food');INSERT INTO hashtag (value) VALUES ('Music');INSERT INTO hashtag (value) VALUES ('Artificial Intelligence');INSERT INTO hashtag (value) VALUES ('Cricket');INSERT INTO hashtag (value) VALUES ('Movies');INSERT INTO hashtag (value) VALUES ('Football');INSERT INTO hashtag (value) VALUES ('Web Development');INSERT INTO hashtag (value) VALUES ('Physics');INSERT INTO hashtag (value) VALUES ('Chemistry');INSERT INTO hashtag (value) VALUES ('Mathematics');INSERT INTO hashtag (value) VALUES ('Biology');INSERT INTO hashtag (value) VALUES ('none');
SELECT * FROM bookmarks WHERE idUSer = 1
UPDATE accounts SET fname='1',lname='1',username='1',email = '1@gmail.com',password='1' WHERE id = 1
UPDATE users SET img='010.avatar.jpg' WHERE id = 1
SELECT userId FROM likeCount

INSERT INTO hashtag (value) SELECT '' WHERE NOT EXISTS (SELECT * FROM hashtag WHERE value = 'Music')
delete from hashtag where id =13
delete from posts where id =1
delete from likeCount where postId =11
delete from bookmarks where idPost =11
select* from posts where hashtagId =13

select * from accounts
select* from users
select* from follower
select* from follows
select* from bookmarks
select* from posts

select* from hashtag 
select* from likeCount

create table admins(
id int primary key IDENTITY,
username varchar(50),
email varchar(50),
[password] varchar(50),
)


create table accounts(
id int primary key IDENTITY,
fname varchar(50),
lname varchar(50),
username varchar(50),
email varchar(50),
[password] varchar(50),
)

create table users(
id int primary key IDENTITY,
idAccount int,
img nvarchar(max) default 'image/010.avatar.jpg',

CONSTRAINT fk_user_account
FOREIGN KEY (idAccount)
REFERENCES accounts(id)
)

create table follows(
id int primary key IDENTITY,
idUser int,
idFollow int,

CONSTRAINT fk_follows_users
FOREIGN KEY (idUser)
REFERENCES users(id)
)

create table follower(
id int primary key IDENTITY,
idUser int,
idFollower int,

CONSTRAINT fk_follower_users
FOREIGN KEY (idUser)
REFERENCES users(id)
)

create table hashtag(
	id INT IDENTITY PRIMARY KEY,
	[value] nvarchar(50)
)

create table posts(
id int primary key IDENTITY,
img nvarchar(max),
descript text,
idUser int,
dateCreate date,
hashtagId int,

CONSTRAINT fk_post_users
FOREIGN KEY (idUser)
REFERENCES users(id),
CONSTRAINT fk_post_hashtag
FOREIGN KEY (hashtagId)
REFERENCES hashtag(id)
)

CREATE TABLE likeCount (
    userId INT,
    postId INT,
    CONSTRAINT fk_likeCount_users FOREIGN KEY (userId) REFERENCES users(id),
    CONSTRAINT fk_likeCount_posts FOREIGN KEY (postId) REFERENCES posts(id),
    CONSTRAINT pk_likeCount PRIMARY KEY (userId, postId)
);

create table bookmarks(
id int primary key IDENTITY,
idUser int,
idPost int null,

CONSTRAINT fk_bookmarks_users
FOREIGN KEY (idUser)
REFERENCES users(id),
CONSTRAINT fk_bookmarks_posts
FOREIGN KEY (idPost)
REFERENCES posts(id)
)





drop table likeCount
drop table reply
drop table comments
drop table bookmarks
drop table posts

drop table follows
drop table follower
drop table users
drop table accounts
drop table hashtag
drop table admins

insert into admins values('tieeeeeeeeens','kiritoasuna0907@gmail.com','01233456789')


select * from users
select * from admins
select * from accounts

DELETE FROM users WHERE id = 6;