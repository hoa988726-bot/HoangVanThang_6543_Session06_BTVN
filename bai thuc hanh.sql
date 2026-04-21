CREATE TABLE post_categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT,
	FOREIGN KEY (cat_id) REFERENCES post_categories (category_id)
);

INSERT INTO post_categories (category_name) 
VALUES 
('Công nghệ'),   
('Đời sống'),    
('Giáo dục'),    
('Thể thao'),    
('Ẩm thực');      

INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

SELECT 
p.post_id,
p.title,
c.category_name
FROM posts p
INNER JOIN  post_categories c
ON p.cat_id = c.category_id;

SELECT 
p.post_id,
p.title,
c.category_name AS "Tên danh mục"
FROM posts p
LEFT JOIN post_categories c
ON p.cat_id = c.category_id;

SELECT 
c.category_id,
c.category_name,
p.title
FROM post_categories c
LEFT JOIN posts p
ON c.category_id = p.cat_id;

SELECT p.post_id, p.title
FROM posts p
LEFT JOIN post_categories c
ON p.cat_id = c.category_id
WHERE c.category_id IS NULL;

SELECT c.category_id,  c.category_name 
FROM post_categories c
LEFT JOIN posts p
ON p.cat_id = c.category_id
WHERE p.post_id IS NULL;

SELECT c.category_id,  c.category_name,
COUNT(p.post_id) AS total_posts
FROM post_categories c
LEFT JOIN posts p
ON p.cat_id = c.category_id
GROUP BY c.category_id, c.category_name;

SELECT 
p.post_id,
p.title,
c.category_name
FROM posts p
INNER JOIN  post_categories c
ON p.cat_id = c.category_id
WHERE c.category_name = 'Công nghệ';

SELECT 
c.category_name,
p.title
FROM post_categories c
LEFT JOIN posts p
ON c.category_id = p.cat_id
UNION
SELECT 
NULL AS category_name,
p.title
FROM posts p
WHERE p.cat_id IS NULL;

SELECT c.category_name,
COUNT(p.post_id) AS total_posts
FROM post_categories c
LEFT JOIN posts p
ON p.cat_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_posts DESC
LIMIT 1;

ALTER TABLE posts
ADD created_at DATETIME DEFAULT CURRENT_TIMESTAMP;

SELECT 
p.post_id,
p.title,
c.category_name,
p.created_at
FROM posts p
LEFT JOIN post_categories c
ON p.cat_id = c.category_id
ORDER BY 
c.category_name ASC,
p.created_at DESC;
