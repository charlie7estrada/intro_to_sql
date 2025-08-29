-- Answer Format:
-- Question Prompt
-- Your Query
-- In comments: What you found as the answer and explain why, as if I can’t read data

-- 1. How many users have 'travel' in their bio?
SELECT COUNT(*) FROM users WHERE bio LIKE '%travel%';
-- 2 users, The first query selects the total amount of users whose bio contains the string "travel"

-- 2. How many posts were created between May 1st and May 10th, 2023?
SELECT COUNT(*), created_at FROM posts WHERE created_at BETWEEN "2023-05-01" AND "2023-05-10";
-- 1 post. I count all the posts created between 5/1-5/10. I include the created_at column to confirm the date lies between the selected range

-- 3. What user has the most comments? (return the user_id)
SELECT COUNT(comment) as num_of_comments, user_id FROM comments GROUP BY user_ID ORDER BY num_of_comments DESC LIMIT 1;
-- User ID #2 (even though technically it is a tie between a few users). Counts all comments and groups users by how many comments they have in descending order limited to the first result

-- 4. How many users have usernames that end with 'er'?
SELECT COUNT(*) FROM users WHERE username LIKE '%er';
-- 2 users. Similar to question 1, I count all users whose username ends with the characters 'er'

-- 5. What post has the most comments? (return the post_id)
SELECT COUNT(comment) as num_of_comments, post_id FROM comments GROUP BY user_ID ORDER BY num_of_comments DESC LIMIT 1;
--  Post ID #1. Similar to question 3, except replace users with posts

-- 6. How many different user IDs have posted content?
SELECT COUNT(DISTINCT user_id) FROM posts;
--  50 users have posted. Counts distinct users that have created at least 1 post

-- 7. What user has the most people following them? (return the user_id)
SELECT COUNT(followed_id) as num_of_follows, followed_id FROM following GROUP BY followed_id ORDER BY num_of_follows DESC LIMIT 1;
-- User ID #1 (even though technically its a tie between a few users). Counts how many times someone has been followed, grouped by their id and displayed in descending order, limited to the first result

-- 8. From users who joined in February 2023, how many have usernames containing 'john'?
SELECT COUNT(username) FROM users WHERE created_at LIKE '2023-02-%' AND username LIKE '%john%';
-- 0 users. Counts usernames, filtered to ensure they were created in Feb 2023 and a name that has john somewhere in it. In this case there are no results that match.

-- 9. From users who joined in March 2023, how many have usernames containing 'mar'?
SELECT COUNT(username) FROM users WHERE created_at LIKE '2023-03-%' AND username LIKE '%mar%';
-- 0 users. Counts usernames, filtered to ensure they were created in March 2023 and a name that has mar somewhere in it. In this case there are no results that match.

-- 10. What post has the most reactions? (return the post_id)
SELECT COUNT(emoji) as num_of_reactions, post_id FROM reactions GROUP BY user_ID ORDER BY num_of_reactions DESC LIMIT 1;
-- Post ID #1. Counts emojis as a total number of reactions, then groups by the user ID and ordered in descending order limited to the first result
