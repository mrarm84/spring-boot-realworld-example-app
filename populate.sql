-- Clear existing data
DELETE FROM article_favorites;
DELETE FROM follows;
DELETE FROM comments;
DELETE FROM article_tags;
DELETE FROM tags;
DELETE FROM articles;
DELETE FROM users;

-- Insert users
INSERT INTO users (id, username, password, email, bio, image) VALUES
('1', 'alice', 'password', 'alice@example.com', 'Software engineer passionate about Java and Spring.', 'alice.jpg'),
('2', 'bob', 'password', 'bob@example.com', 'Frontend developer specializing in React.', 'bob.jpg'),
('3', 'charlie', 'password', 'charlie@example.com', 'Full-stack developer with a love for open source.', 'charlie.jpg'),
('4', 'dave', 'password', 'dave@example.com', 'DevOps engineer focusing on automation.', 'dave.jpg');

-- Insert articles
INSERT INTO articles (id, user_id, slug, title, description, body, created_at, updated_at) VALUES
('1', '1', 'how-to-learn-spring', 'How to Learn Spring Boot', 'A comprehensive guide to getting started with Spring Boot.', 'Spring Boot is a powerful framework for building Java applications...', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('2', '2', 'react-best-practices', 'React Best Practices', 'Tips and tricks for writing better React code.', 'React is a popular library for building user interfaces...', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('3', '3', 'full-stack-development', 'Full Stack Development Tips', 'Insights into building full-stack applications.', 'Full-stack development involves both frontend and backend...', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('4', '1', 'java-performance-tuning', 'Java Performance Tuning', 'Techniques to optimize Java application performance.', 'Performance tuning is crucial for enterprise applications...', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('5', '4', 'docker-for-developers', 'Docker for Developers', 'Introduction to using Docker in development.', 'Docker simplifies application deployment and scaling...', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('6', '2', 'javascript-es6-features', 'ES6 Features You Should Know', 'Essential ES6 features for modern JavaScript.', 'ES6 brought many new features to JavaScript...', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Insert tags
INSERT INTO tags (id, name) VALUES
('1', 'java'),
('2', 'spring'),
('3', 'react'),
('4', 'javascript'),
('5', 'tutorial'),
('6', 'performance'),
('7', 'docker'),
('8', 'devops'),
('9', 'fullstack'),
('10', 'es6');

-- Insert article_tags
INSERT INTO article_tags (article_id, tag_id) VALUES
('1', '1'), ('1', '2'), ('1', '5'),
('2', '3'), ('2', '4'), ('2', '5'),
('3', '9'), ('3', '5'),
('4', '1'), ('4', '6'),
('5', '7'), ('5', '8'),
('6', '4'), ('6', '10');

-- Insert comments
INSERT INTO comments (id, body, article_id, user_id, created_at, updated_at) VALUES
('1', 'Great article! Very helpful for beginners.', '1', '2', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('2', 'I agree, Spring Boot makes development so much easier.', '1', '3', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('3', 'Thanks for the React tips!', '2', '1', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('4', 'Looking forward to more content on full-stack.', '3', '4', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('5', 'Performance tuning is always tricky, good insights.', '4', '2', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('6', 'Docker has changed the way I deploy apps.', '5', '1', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('7', 'ES6 features are game changers.', '6', '3', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('8', 'Can you write more on advanced Spring topics?', '1', '4', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('9', 'This helped me optimize my React app.', '2', '4', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('10', 'Nice overview of full-stack challenges.', '3', '2', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Insert follows
INSERT INTO follows (user_id, follow_id) VALUES
('1', '2'),
('1', '3'),
('2', '1'),
('2', '4'),
('3', '1'),
('4', '2'),
('4', '3');

-- Insert article_favorites
INSERT INTO article_favorites (article_id, user_id) VALUES
('1', '2'),
('1', '3'),
('2', '1'),
('2', '4'),
('3', '1'),
('4', '2'),
('5', '3'),
('6', '1'),
('6', '4');