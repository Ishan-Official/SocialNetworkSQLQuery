create database SocialNetwork;
use SocialNetwork;

CREATE TABLE Registration(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100) NOT NULL,
    Password VARCHAR(100) NOT NULL,
    PhoneNo VARCHAR(100),
    IsActive INT DEFAULT 1,
    IsApproved INT DEFAULT 0,
    UserType VARCHAR(20) DEFAULT 'USER'  -- Added UserType
);

-- 3. Create Article table
CREATE TABLE Article(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title VARCHAR(100),
    Content VARCHAR(MAX),
    Email VARCHAR(100),
    Image VARCHAR(MAX),
    IsActive INT DEFAULT 1,
    IsApproved INT DEFAULT 0,
    Type VARCHAR(20) default 'Page'
);


-- 4. Create News table
CREATE TABLE News(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title VARCHAR(100),
    Content VARCHAR(MAX),
    Email VARCHAR(100),
    IsActive INT DEFAULT 1,
    CreatedOn DATETIME DEFAULT GETDATE()
);


-- 5. Create Events table
CREATE TABLE Events(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title VARCHAR(100),
    Content VARCHAR(MAX),
    Email VARCHAR(100),
    IsActive INT DEFAULT 1,
    CreatedOn DATETIME DEFAULT GETDATE()
);

-- 6. Create Staff table
CREATE TABLE Staff(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Password VARCHAR(100),
    PhoneNo VARCHAR(100),
    IsActive INT DEFAULT 1,
    IsApproved INT DEFAULT 1,
    UserType VARCHAR(100) 
);


INSERT INTO Registration(Name, Email, Password, PhoneNo, IsActive, IsApproved, UserType)
VALUES ('Admin User', 'admin', 'admin', '0000000000', 1, 1, 'ADMIN');
INSERT INTO Registration(Name, Email, Password, PhoneNo, IsActive, IsApproved, UserType)
VALUES ('Sushant Baskota', 'sushant@gmail.com', 'sushant@1920', '9861118101', 1, 1, 'USER');

UPDATE Registration SET IsApproved = 1 WHERE Id = 2;

-- 8. Check Registration table
SELECT * FROM Registration;


INSERT INTO Article(Title,Content,Email,Image,IsActive,IsApproved,Type)
values('Engineer','AI Engineer','ishan01@gmail.com','1-ishan.jpg',1,1,'Page');
INSERT INTO Article(Title,Content,Email,Image,IsActive,IsApproved,Type)
values('Software Engineer','FullStack Developer','ishan01@gmail.com','Avatarclips.jpg',1,1,'Page');
INSERT INTO Article(Title,Content,Email,Image,IsActive,IsApproved,Type)
values('Software ','FullStack Developer','ishan01@gmail.com','Avatarclips.jpg',1,1,'Page');

select * from Article;
SELECT * FROM Article WHERE Type='Page' AND IsActive=1;

INSERT INTO News(Title,Content,Email,IsActive,CreatedOn)
values('Engineer ','AI Engineer','ishan01@gmail.com',1,GETDATE());
select * from News;

SELECT * FROM Staff;

SELECT * FROM Registration;


