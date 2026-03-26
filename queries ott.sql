use ott_platform;

-- Show all users in the system
select * from user;

-- users from India
SELECT userName, country
FROM user
WHERE country = 'India';

-- content released in 2017 or after
SELECT title, releaseYear
FROM content
WHERE releaseYear >= 2017;

-- display only movies
SELECT title
FROM content
WHERE contentType = 'movie';

-- content sorting
SELECT title, releaseYear
FROM content
ORDER BY releaseYear ;

-- total no.of movies
SELECT COUNT(*)
FROM content
WHERE contentType = 'movie';

-- users and their subscription plans
SELECT user.userName, subscription.planType
FROM user
JOIN subscription
ON user.userId = subscription.userId;

-- content watched through profiles
SELECT profile.profileName, content.title
FROM watchHistory
JOIN profile ON watchHistory.profileId = profile.profileId
JOIN content ON watchHistory.contentId = content.contentId;

-- premium subscription users
SELECT user.userName
FROM user
JOIN subscription
ON user.userId = subscription.userId
WHERE planType = 'premium';

-- movie ratings
SELECT content.title, rating.ratingValue
FROM rating
JOIN content
ON rating.contentId = content.contentId;

-- payment methods used by premium users
SELECT payment.paymentMethod
FROM payment
JOIN subscription 
ON payment.subscriptionId = subscription.subscriptionId
WHERE subscription.planType = 'premium';



