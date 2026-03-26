DROP DATABASE IF EXISTS ott_platform;
CREATE DATABASE ott_platform;
USE ott_platform;

CREATE TABLE user (
  userId INT AUTO_INCREMENT PRIMARY KEY,
  userName      VARCHAR(100) NOT NULL,
  userEmail     VARCHAR(255) UNIQUE NOT NULL,
  mobileNumber  VARCHAR(20)  UNIQUE,
  passwordHash     VARCHAR(255) NOT NULL,
  country       VARCHAR(100),
  dateJoined    DATETIME     NOT NULL,
  accountStatus ENUM('active','suspended','deleted') NOT NULL DEFAULT 'active',
  createdAt     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updatedAt     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP 
                             ON UPDATE CURRENT_TIMESTAMP
);


CREATE TABLE subscription (
  subscriptionId INT AUTO_INCREMENT PRIMARY KEY,
  userId INT,
  planType ENUM('basic','standard','premium') NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  billingCycle ENUM('monthly','annual') NOT NULL,
  maxScreens INT NOT NULL,
  videoQuality ENUM('SD','HD','UHD') NOT NULL,
  maxDevices INT NOT NULL,
  downloadAllowed BOOLEAN NOT NULL,
  startDate DATETIME NOT NULL,
  endDate DATETIME,
  status ENUM('active','cancelled','paused','expired') NOT NULL,
  autoRenew BOOLEAN DEFAULT TRUE,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP 
            ON UPDATE CURRENT_TIMESTAMP,

  FOREIGN KEY (userId) REFERENCES user(userId)
);


CREATE TABLE profile (
  profileId INT AUTO_INCREMENT PRIMARY KEY,
  userId INT,

  profileName VARCHAR(100) NOT NULL,
  profilePicture VARCHAR(255),

  ageRating ENUM('all','7+','13+','16+','18+') DEFAULT 'all',
  languagePreference VARCHAR(20) DEFAULT 'en',
  isKidsProfile BOOLEAN DEFAULT FALSE,

  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  FOREIGN KEY (userId) REFERENCES user(userId)
);

CREATE TABLE content (
  contentId INT AUTO_INCREMENT PRIMARY KEY,

  title VARCHAR(255) NOT NULL,
  description TEXT,

  releaseYear INT,
  duration INT,

  contentType ENUM('movie','series','documentary') NOT NULL,
  maturityRating ENUM('U','UA','A','R') NOT NULL,

  language VARCHAR(50) NOT NULL,

  trailerUrl VARCHAR(255),
  videoUrl VARCHAR(255) NOT NULL,

  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE watchHistory (
  watchId INT AUTO_INCREMENT PRIMARY KEY,

  profileId INT,
  contentId INT,

  watchDate DATETIME NOT NULL,
  progressTime INT DEFAULT 0,
  completed BOOLEAN DEFAULT FALSE,
  lastWatched DATETIME NOT NULL,

  FOREIGN KEY (profileId) REFERENCES profile(profileId),
  FOREIGN KEY (contentId) REFERENCES content(contentId)
);

CREATE TABLE rating (
  ratingId INT AUTO_INCREMENT PRIMARY KEY,

  profileId INT,
  contentId INT,

  ratingValue INT NOT NULL,
  review TEXT,

  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  FOREIGN KEY (profileId) REFERENCES profile(profileId),
  FOREIGN KEY (contentId) REFERENCES content(contentId)
);

CREATE TABLE payment (
  paymentId INT AUTO_INCREMENT PRIMARY KEY,

  subscriptionId INT,

  paymentDate DATETIME NOT NULL,
  amount DECIMAL(10,2) NOT NULL,

  paymentMethod ENUM('card','upi','wallet','netbanking') NOT NULL,
  paymentStatus ENUM('success','failed','pending') NOT NULL,

  transactionId VARCHAR(100) UNIQUE,

  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (subscriptionId) REFERENCES subscription(subscriptionId)
);

INSERT INTO user (userName,userEmail,mobileNumber,passwordHash,country,dateJoined) VALUES
('Rahul Sharma','rahul87@gmail.com','9845621347','hash','India',NOW()),
('Emily Carter','emily92@yahoo.com','7429816350','hash','USA',NOW()),
('Luis Fernandez','lfernandez23@outlook.com','8891734625','hash','Spain',NOW()),
('Yuki Tanaka','yuki.t91@gmail.com','7314625980','hash','Japan',NOW()),
('Ahmed Hassan','ahmed77@gmail.com','9567132480','hash','UAE',NOW()),
('Olivia Brown','olivia88@yahoo.com','8246715392','hash','UK',NOW()),
('Carlos Mendes','cmendes34@gmail.com','9084621735','hash','Brazil',NOW()),
('Ananya Iyer','ananya19@gmail.com','9735162480','hash','India',NOW()),
('Jack Wilson','jack54@outlook.com','7648239150','hash','Canada',NOW()),
('Fatima Noor','fatima90@gmail.com','8832146759','hash','Pakistan',NOW()),
('Arjun Patel','arjun21@gmail.com','9715238640','hash','India',NOW()),
('Sophia Martinez','sophia45@yahoo.com','7645129830','hash','Mexico',NOW()),
('Daniel Lee','daniel78@gmail.com','8124596730','hash','South Korea',NOW()),
('Sara Johansson','sara29@gmail.com','9247163580','hash','Sweden',NOW()),
('Ravi Nair','ravi56@yahoo.com','9782153460','hash','India',NOW()),
('Mikhail Petrov','petrov41@gmail.com','8237619450','hash','Russia',NOW()),
('Chen Wei','chen88@gmail.com','9846123570','hash','China',NOW()),
('Laura Smith','laura73@gmail.com','7145832690','hash','USA',NOW()),
('Aditi Kapoor','aditi44@yahoo.com','9736418250','hash','India',NOW()),
('Noah Anderson','noah12@gmail.com','7652149830','hash','Australia',NOW()),
('Marco Rossi','marco90@gmail.com','8435219670','hash','Italy',NOW()),
('Isabella Silva','isabella11@gmail.com','9136725480','hash','Brazil',NOW()),
('Omar Khalid','omar22@yahoo.com','9681453720','hash','Saudi Arabia',NOW()),
('Priyanka Singh','priyanka66@gmail.com','8792134650','hash','India',NOW()),
('James Walker','jwalker58@gmail.com','7426918350','hash','USA',NOW()),
('Hiroshi Sato','hiroshi39@gmail.com','9124765830','hash','Japan',NOW()),
('Lucas Oliveira','lucas27@yahoo.com','8267143950','hash','Brazil',NOW()),
('Elena Popov','elena73@gmail.com','9347182560','hash','Russia',NOW()),
('David Johnson','david48@gmail.com','7658431290','hash','USA',NOW()),
('Sneha Kulkarni','sneha19@gmail.com','9724618350','hash','India',NOW()),
('Mohammed Ali','mohammed63@gmail.com','8635147290','hash','Egypt',NOW()),
('Nina Kovac','nina31@gmail.com','9548137260','hash','Croatia',NOW()),
('George Baker','george88@yahoo.com','7425619830','hash','UK',NOW()),
('Sanjay Verma','sanjay72@gmail.com','9843715260','hash','India',NOW()),
('Julia Fischer','julia53@gmail.com','8239471560','hash','Germany',NOW()),
('Pedro Alvarez','pedro21@gmail.com','9172648350','hash','Argentina',NOW()),
('Kavya Reddy','kavya95@gmail.com','9785413620','hash','India',NOW()),
('Thomas Clark','thomas36@gmail.com','7538214690','hash','USA',NOW()),
('Amir Rahman','amir42@gmail.com','8947362150','hash','Bangladesh',NOW()),
('Siddhartha Rao','siddhartha18@gmail.com','9841762350','hash','India',NOW());

INSERT INTO content
(title,description,releaseYear,duration,contentType,maturityRating,language,trailerUrl,videoUrl)
VALUES
('RRR','Historical action epic',2022,182,'movie','UA','Telugu','t1','v1'),
('Inception','Dream heist thriller',2010,148,'movie','UA','English','t2','v2'),
('Money Heist','Spanish crime series',2017,50,'series','A','Spanish','t3','v3'),
('Planet Earth','Nature documentary',2006,60,'documentary','U','English','t4','v4'),
('Bahubali','Epic Indian fantasy',2015,159,'movie','UA','Telugu','t5','v5'),
('Dark','Time travel thriller',2017,55,'series','A','German','t6','v6'),
('Interstellar','Space exploration',2014,169,'movie','UA','English','t7','v7'),
('Narcos','Drug cartel drama',2015,50,'series','A','English','t8','v8'),
('Breaking Bad','Crime drama',2008,47,'series','A','English','t9','v9'),
('Our Planet','Nature documentary',2019,60,'documentary','U','English','t10','v10'),
('Joker','Psychological drama',2019,122,'movie','A','English','t11','v11'),
('Avengers Endgame','Marvel superhero film',2019,181,'movie','UA','English','t12','v12'),
('Parasite','Korean thriller',2019,132,'movie','A','Korean','t13','v13'),
('Squid Game','Survival drama',2021,50,'series','A','Korean','t14','v14'),
('Friends','Comedy sitcom',1994,25,'series','U','English','t15','v15'),
('Stranger Things','Sci fi horror',2016,50,'series','UA','English','t16','v16'),
('Chernobyl','Historical drama',2019,60,'series','A','English','t17','v17'),
('Dangal','Sports drama',2016,161,'movie','U','Hindi','t18','v18'),
('PK','Satirical comedy',2014,153,'movie','UA','Hindi','t19','v19'),
('3 Idiots','Engineering comedy drama',2009,170,'movie','U','Hindi','t20','v20'),
('Extraction','Action thriller',2020,116,'movie','A','English','t21','v21'),
('The Crown','Royal drama series',2016,58,'series','UA','English','t22','v22'),
('Loki','Marvel series',2021,50,'series','UA','English','t23','v23'),
('The Witcher','Fantasy adventure',2019,60,'series','A','English','t24','v24'),
('Black Mirror','Sci fi anthology',2011,60,'series','A','English','t25','v25'),
('Frozen','Animated musical',2013,102,'movie','U','English','t26','v26'),
('Toy Story','Animated comedy',1995,81,'movie','U','English','t27','v27'),
('Titanic','Romantic drama',1997,195,'movie','UA','English','t28','v28'),
('Gladiator','Historical epic',2000,155,'movie','A','English','t29','v29'),
('The Social Network','Tech drama',2010,120,'movie','UA','English','t30','v30'),
('Top Gun Maverick','Action aviation film',2022,130,'movie','UA','English','t31','v31'),
('Spider Man No Way Home','Marvel action',2021,148,'movie','UA','English','t32','v32'),
('Avatar','Sci fi epic',2009,162,'movie','UA','English','t33','v33'),
('Avatar Way of Water','Sci fi sequel',2022,192,'movie','UA','English','t34','v34'),
('Tenet','Time inversion thriller',2020,150,'movie','UA','English','t35','v35'),
('John Wick','Action assassin film',2014,101,'movie','A','English','t36','v36'),
('Matrix','Cyberpunk sci fi',1999,136,'movie','A','English','t37','v37'),
('Peaky Blinders','Crime drama',2013,55,'series','A','English','t38','v38'),
('Sherlock','Detective series',2010,90,'series','UA','English','t39','v39'),
('The Office','Workplace comedy',2005,22,'series','U','English','t40','v40');

INSERT INTO profile 
(userId, profileName, profilePicture, ageRating, languagePreference, isKidsProfile)
VALUES
(1,'Rahul Profile','rahul.png','all','en',FALSE),
(2,'Emily Profile','emily.png','13+','en',FALSE),
(3,'Luis Profile','luis.png','16+','es',FALSE),
(4,'Yuki Anime','yuki.png','13+','jp',FALSE),
(5,'Ahmed Kids','ahmedkids.png','7+','ar',TRUE),
(6,'Olivia Home','olivia.png','all','en',FALSE),
(7,'Carlos Movies','carlos.png','16+','pt',FALSE),
(8,'Ananya TV','ananya.png','13+','hi',FALSE),
(9,'Jack Stream','jack.png','13+','en',FALSE),
(10,'Fatima Cinema','fatima.png','16+','ur',FALSE),
(11,'Arjun Sports','arjun.png','13+','hi',FALSE),
(12,'Sophia Watch','sophia.png','13+','es',FALSE),
(13,'Daniel Shows','daniel.png','16+','kr',FALSE),
(14,'Sara Nordic','sara.png','13+','sv',FALSE),
(15,'Ravi Movies','ravi.png','all','ml',FALSE),
(16,'Mikhail TV','mikhail.png','18+','ru',FALSE),
(17,'Chen Media','chen.png','13+','zh',FALSE),
(18,'Laura Cinema','laura.png','13+','en',FALSE),
(19,'Aditi Family','aditi.png','all','hi',FALSE),
(20,'Noah Kids','noah.png','7+','en',TRUE),
(21,'Marco Italia','marco.png','16+','it',FALSE),
(22,'Isabella TV','isabella.png','13+','pt',FALSE),
(23,'Omar Movies','omar.png','16+','ar',FALSE),
(24,'Priyanka Shows','priyanka.png','13+','hi',FALSE),
(25,'James Home','james.png','13+','en',FALSE),
(26,'Hiroshi Anime','hiroshi.png','13+','jp',FALSE),
(27,'Lucas Sports','lucas.png','16+','pt',FALSE),
(28,'Elena Cinema','elena.png','18+','ru',FALSE),
(29,'David Movies','david.png','13+','en',FALSE),
(30,'Sneha Kids','sneha.png','7+','hi',TRUE),
(31,'Mohammed TV','mohammed.png','16+','ar',FALSE),
(32,'Nina Watch','nina.png','13+','hr',FALSE),
(33,'George Home','george.png','13+','en',FALSE),
(34,'Sanjay Cinema','sanjay.png','16+','hi',FALSE),
(35,'Julia Stream','julia.png','13+','de',FALSE),
(36,'Pedro Movies','pedro.png','16+','es',FALSE),
(37,'Kavya TV','kavya.png','all','te',FALSE),
(38,'Thomas Cinema','thomas.png','16+','en',FALSE),
(39,'Amir Profile','amir.png','13+','bn',FALSE),
(40,'Siddhartha Watch','sid.png','13+','en',FALSE);

INSERT INTO subscription
(userId,planType,price,billingCycle,maxScreens,videoQuality,maxDevices,downloadAllowed,startDate,endDate,status,autoRenew)
VALUES
(1,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(2,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(3,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(4,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(5,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(6,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(7,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(8,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(9,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(10,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(11,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(12,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(13,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(14,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(15,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(16,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(17,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(18,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(19,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(20,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(21,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(22,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(23,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(24,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(25,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(26,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(27,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(28,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(29,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(30,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(31,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(32,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(33,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(34,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(35,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(36,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(37,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE),
(38,'premium',699,'annual',4,'UHD',5,TRUE,NOW(),NULL,'active',TRUE),
(39,'standard',399,'monthly',2,'HD',3,TRUE,NOW(),NULL,'active',TRUE),
(40,'basic',199,'monthly',1,'SD',1,TRUE,NOW(),NULL,'active',TRUE);

INSERT INTO watchHistory
(profileId,contentId,watchDate,progressTime,completed,lastWatched)
VALUES
(1,1,NOW(),120,TRUE,NOW()),
(2,2,NOW(),80,FALSE,NOW()),
(3,3,NOW(),50,TRUE,NOW()),
(4,4,NOW(),40,FALSE,NOW()),
(5,5,NOW(),90,TRUE,NOW()),
(6,6,NOW(),20,FALSE,NOW()),
(7,7,NOW(),100,TRUE,NOW()),
(8,8,NOW(),60,FALSE,NOW()),
(9,9,NOW(),30,FALSE,NOW()),
(10,10,NOW(),110,TRUE,NOW()),
(11,11,NOW(),70,FALSE,NOW()),
(12,12,NOW(),150,TRUE,NOW()),
(13,13,NOW(),60,FALSE,NOW()),
(14,14,NOW(),40,FALSE,NOW()),
(15,15,NOW(),90,TRUE,NOW()),
(16,16,NOW(),35,FALSE,NOW()),
(17,17,NOW(),45,TRUE,NOW()),
(18,18,NOW(),120,TRUE,NOW()),
(19,19,NOW(),70,FALSE,NOW()),
(20,20,NOW(),100,TRUE,NOW()),
(21,21,NOW(),80,FALSE,NOW()),
(22,22,NOW(),60,FALSE,NOW()),
(23,23,NOW(),30,FALSE,NOW()),
(24,24,NOW(),50,TRUE,NOW()),
(25,25,NOW(),20,FALSE,NOW()),
(26,26,NOW(),40,FALSE,NOW()),
(27,27,NOW(),70,TRUE,NOW()),
(28,28,NOW(),60,FALSE,NOW()),
(29,29,NOW(),100,TRUE,NOW()),
(30,30,NOW(),30,FALSE,NOW()),
(31,31,NOW(),90,TRUE,NOW()),
(32,32,NOW(),80,FALSE,NOW()),
(33,33,NOW(),50,TRUE,NOW()),
(34,34,NOW(),45,FALSE,NOW()),
(35,35,NOW(),60,FALSE,NOW()),
(36,36,NOW(),90,TRUE,NOW()),
(37,37,NOW(),30,FALSE,NOW()),
(38,38,NOW(),70,TRUE,NOW()),
(39,39,NOW(),60,FALSE,NOW()),
(40,40,NOW(),100,TRUE,NOW());

INSERT INTO rating
(profileId,contentId,ratingValue,review)
VALUES
(1,1,5,'Excellent movie'),
(2,2,4,'Very good'),
(3,3,5,'Amazing series'),
(4,4,4,'Nice documentary'),
(5,5,5,'Epic film'),
(6,6,3,'Interesting'),
(7,7,5,'Loved it'),
(8,8,4,'Great show'),
(9,9,5,'Fantastic'),
(10,10,4,'Good watch'),
(11,11,5,'Brilliant'),
(12,12,4,'Great movie'),
(13,13,5,'Outstanding'),
(14,14,4,'Entertaining'),
(15,15,5,'Classic'),
(16,16,4,'Very good'),
(17,17,5,'Powerful story'),
(18,18,5,'Inspiring'),
(19,19,4,'Funny movie'),
(20,20,5,'Amazing film'),
(21,21,4,'Good action'),
(22,22,4,'Well made'),
(23,23,5,'Fantastic'),
(24,24,4,'Interesting plot'),
(25,25,5,'Thought provoking'),
(26,26,4,'Fun movie'),
(27,27,5,'Classic animation'),
(28,28,4,'Emotional story'),
(29,29,5,'Epic battle scenes'),
(30,30,4,'Tech drama'),
(31,31,5,'Great action'),
(32,32,5,'Marvel masterpiece'),
(33,33,5,'Visual masterpiece'),
(34,34,4,'Beautiful world'),
(35,35,4,'Complex plot'),
(36,36,5,'Amazing action'),
(37,37,5,'Legendary film'),
(38,38,4,'Stylish series'),
(39,39,5,'Brilliant detective'),
(40,40,4,'Very funny');

INSERT INTO payment
(subscriptionId,paymentDate,amount,paymentMethod,paymentStatus,transactionId)
VALUES
(1,NOW(),199,'upi','success','TXN1001'),
(2,NOW(),399,'card','success','TXN1002'),
(3,NOW(),699,'netbanking','success','TXN1003'),
(4,NOW(),199,'wallet','success','TXN1004'),
(5,NOW(),699,'upi','success','TXN1005'),
(6,NOW(),399,'card','success','TXN1006'),
(7,NOW(),199,'upi','success','TXN1007'),
(8,NOW(),699,'netbanking','success','TXN1008'),
(9,NOW(),399,'wallet','success','TXN1009'),
(10,NOW(),199,'upi','success','TXN1010'),
(11,NOW(),699,'card','success','TXN1011'),
(12,NOW(),399,'upi','success','TXN1012'),
(13,NOW(),199,'wallet','success','TXN1013'),
(14,NOW(),699,'card','success','TXN1014'),
(15,NOW(),399,'netbanking','success','TXN1015'),
(16,NOW(),199,'upi','success','TXN1016'),
(17,NOW(),699,'card','success','TXN1017'),
(18,NOW(),399,'wallet','success','TXN1018'),
(19,NOW(),199,'upi','success','TXN1019'),
(20,NOW(),699,'netbanking','success','TXN1020'),
(21,NOW(),399,'card','success','TXN1021'),
(22,NOW(),199,'wallet','success','TXN1022'),
(23,NOW(),699,'upi','success','TXN1023'),
(24,NOW(),399,'card','success','TXN1024'),
(25,NOW(),199,'upi','success','TXN1025'),
(26,NOW(),699,'wallet','success','TXN1026'),
(27,NOW(),399,'netbanking','success','TXN1027'),
(28,NOW(),199,'card','success','TXN1028'),
(29,NOW(),699,'upi','success','TXN1029'),
(30,NOW(),399,'wallet','success','TXN1030'),
(31,NOW(),199,'card','success','TXN1031'),
(32,NOW(),699,'netbanking','success','TXN1032'),
(33,NOW(),399,'upi','success','TXN1033'),
(34,NOW(),199,'wallet','success','TXN1034'),
(35,NOW(),699,'card','success','TXN1035'),
(36,NOW(),399,'upi','success','TXN1036'),
(37,NOW(),199,'wallet','success','TXN1037'),
(38,NOW(),699,'netbanking','success','TXN1038'),
(39,NOW(),399,'card','success','TXN1039'),
(40,NOW(),199,'upi','success','TXN1040');

