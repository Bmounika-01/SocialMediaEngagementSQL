CREATE DATABASE social_media_db;
USE social_media_db;

-----------------------------------------------------------------------------------
-- 1.Schema Design
-----------------------------------------------------------------------------------

-- Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Posts Table
CREATE TABLE posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    like_count INT DEFAULT 0,
    comment_count INT DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Likes Table
CREATE TABLE likes (
    like_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    post_id INT,
    liked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, post_id),  -- no duplicate likes
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE
);

-- Comments Table
CREATE TABLE comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT,
    user_id INT,
    comment_text TEXT NOT NULL,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

----------------------------------------------------------------------------------
-- 2. Populate Realistic Data
----------------------------------------------------------------------------------
 
INSERT INTO users (user_id, username, email, joined_at) VALUES
(1, 'Mounika', 'mouni@example.com', '2025-09-28'),
(2, 'Krish', 'krish@example.com', '2025-09-28'),
(3, 'Chintu', 'chintu@example.com', '2025-09-29'),
(4, 'Sony', 'sony@example.com', '2025-09-30'),
(5, 'Kalpana', 'kalp@example.com', '2025-09-30'),
(6, 'Swetha', 'swetha@example.com', '2025-10-01'),
(7, 'Deepu', 'deepu@example.com', '2025-10-02'),
(8, 'Gyani', 'gyani@example.com', '2025-10-02'),
(9, 'Vani', 'vani@example.com', '2025-10-03'),
(10, 'Siri', 'siri@example.com', '2025-10-03');

INSERT INTO posts (post_id, user_id, content, created_at, like_count, comment_count) VALUES
(1, 1, 'Good morning! First post here.', '2025-10-01 08:15:00', 0, 0),
(2, 2, 'Loving this platform!', '2025-10-02 10:05:00', 0, 0),
(3, 3, 'Check out this cool sunset!', '2025-10-02 18:30:00', 0, 0),
(4, 4, 'Any book recommendations?', '2025-10-03 20:00:00', 0, 0),
(5, 5, 'Just finished my workout 💪', '2025-10-04 07:45:00', 0, 0),
(6, 6, 'Coffee makes everything better ☕', '2025-10-05 09:00:00', 0, 0),
(7, 7, 'Happy weekend everyone!', '2025-10-05 12:20:00', 0, 0),
(8, 8, 'Cooking pasta tonight 🍝', '2025-10-06 19:10:00', 0, 0),
(9, 9, 'Nature walk was amazing today 🌿', '2025-10-07 06:40:00', 0, 0),
(10, 10, 'Anyone up for gaming?', '2025-10-07 22:15:00', 0, 0),
(11, 1, 'Monday blues 😴', '2025-10-08 08:00:00', 0, 0),
(12, 2, 'Productivity tips needed!', '2025-10-10 09:30:00', 0, 0),
(13, 3, 'Trying new coding project 🚀', '2025-10-11 15:00:00', 0, 0),
(14, 4, 'Weekend vibes 🎶', '2025-10-12 19:00:00', 0, 0),
(15, 5, 'Self-care Sunday 🧘', '2025-10-13 08:30:00', 0, 0),
(16, 6, 'Excited about my new job!', '2025-10-15 14:45:00', 0, 0),
(17, 7, 'Reading a great novel 📖', '2025-10-18 20:15:00', 0, 0),
(18, 8, 'Trying a new recipe 🍲', '2025-10-21 17:30:00', 0, 0),
(19, 9, 'Chilling with friends 🎉', '2025-10-25 21:00:00', 0, 0),
(20, 10, 'Goodbye October, hello November!', '2025-10-31 23:50:00', 0, 0);

INSERT INTO likes (like_id, user_id, post_id, liked_at) VALUES
(1, 2, 1, '2025-10-01 09:00:00'),
(2, 3, 1, '2025-10-01 10:15:00'),
(3, 4, 2, '2025-10-02 12:00:00'),
(4, 5, 3, '2025-10-02 19:00:00'),
(5, 6, 3, '2025-10-02 19:15:00'),
(6, 7, 4, '2025-10-03 21:00:00'),
(7, 8, 5, '2025-10-04 08:10:00'),
(8, 9, 5, '2025-10-04 09:00:00'),
(9, 10, 6, '2025-10-05 09:30:00'),
(10, 1, 7, '2025-10-05 13:00:00'),
(11, 2, 8, '2025-10-06 20:00:00'),
(12, 3, 9, '2025-10-07 07:30:00'),
(13, 4, 10, '2025-10-07 23:00:00'),
(14, 5, 11, '2025-10-08 08:45:00'),
(15, 6, 12, '2025-10-10 10:15:00'),
(16, 7, 13, '2025-10-11 15:45:00'),
(17, 8, 14, '2025-10-12 20:30:00'),
(18, 9, 15, '2025-10-13 09:00:00'),
(19, 10, 16, '2025-10-15 15:00:00'),
(20, 1, 20, '2025-10-31 23:55:00');

INSERT INTO comments (comment_id, user_id, post_id, comment_text, commented_at) VALUES
(1, 3, 1, 'Welcome Chintu!', '2025-10-01 09:30:00'),
(2, 4, 2, 'True that!', '2025-10-02 10:30:00'),
(3, 5, 3, 'Wow, amazing view!', '2025-10-02 19:10:00'),
(4, 6, 4, 'Read "Atomic Habits".', '2025-10-03 20:30:00'),
(5, 7, 5, 'Great job!', '2025-10-04 08:20:00'),
(6, 8, 6, 'Me too, love coffee!', '2025-10-05 09:45:00'),
(7, 9, 7, 'Happy weekend!', '2025-10-05 12:45:00'),
(8, 10, 8, 'Yummy pasta 😋', '2025-10-06 19:30:00'),
(9, 1, 9, 'Sounds peaceful.', '2025-10-07 07:00:00'),
(10, 2, 10, 'Count me in!', '2025-10-07 22:45:00'),
(11, 3, 11, 'Same here!', '2025-10-08 08:15:00'),
(12, 4, 13, 'Good luck with coding!', '2025-10-11 15:15:00'),
(13, 5, 14, 'Nice playlist?', '2025-10-12 19:30:00'),
(14, 6, 15, 'Meditation helps!', '2025-10-13 08:45:00'),
(15, 7, 16, 'Congrats on new job!', '2025-10-15 15:10:00'),
(16, 8, 18, 'What recipe?', '2025-10-21 18:00:00'),
(17, 9, 19, 'Party time!', '2025-10-25 21:30:00'),
(18, 10, 20, 'Goodbye October!', '2025-10-31 23:58:00');

---------------------------------------------------------------------------------------
-- 3. Views for Analytics
---------------------------------------------------------------------------------------

-- Top posts by likes
CREATE VIEW top_posts_by_likes AS
SELECT p.post_id, p.content, u.username, p.like_count
FROM posts p
JOIN users u ON p.user_id = u.user_id
ORDER BY p.like_count DESC;

-- Engagement score (likes + comments)
CREATE OR REPLACE VIEW post_engagement AS
SELECT 
    p.post_id,
    u.username,
    p.content,
    (COUNT(DISTINCT l.like_id) + COUNT(DISTINCT c.comment_id)) AS engagement_score
FROM posts p
JOIN users u ON p.user_id = u.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
LEFT JOIN comments c ON p.post_id = c.post_id
GROUP BY p.post_id, u.username, p.content
ORDER BY engagement_score DESC;


-------------------------------------------------------------------------------------
-- 4. Window Functions for Rankings 
-------------------------------------------------------------------------------------

-- Ranking posts by engagement
SELECT 
p.post_id,
u.username, 
p.content,

       (p.like_count + p.comment_count) AS engagement_score,
       RANK() OVER (ORDER BY (p.like_count + p.comment_count) DESC) AS post_rank
FROM posts p
JOIN users u ON p.user_id = u.user_id;

------------------------------------------------------------------------------------------
-- 5. Triggers to Auto-update Counts
------------------------------------------------------------------------------------------

-- Trigger to update like count
DELIMITER //
CREATE TRIGGER trg_update_like_count
AFTER INSERT ON likes
FOR EACH ROW
BEGIN
    UPDATE posts SET like_count = like_count + 1
    WHERE post_id = NEW.post_id;
    
    UPDATE post_engagement SET post_engagement = post_engagement + 1
    WHERE post_id = NEW.post_id;
    
    
END;
//
DELIMITER ;

-- Trigger to update comment count
DELIMITER //
CREATE TRIGGER trg_update_comment_count
AFTER INSERT ON comments
FOR EACH ROW
BEGIN
    UPDATE posts SET comment_count = comment_count + 1
    WHERE post_id = NEW.post_id;
    
    SET @increment = 2;
    UPDATE post_engagement
    SET engagement_score =  engagement_score + @increment
	WHERE post_id = NEW.post_id;
END;
//
DELIMITER ;

------------------------------------------------------------------------------------
-- 6. Export Engagement Reports 
------------------------------------------------------------------------------------
SELECT *
FROM post_engagement

