Задание 1

SELECT *
FROM books
WHERE publish_year BETWEEN 1990 AND 1999
  AND page_count > 200;

Задание 2

SELECT *
FROM authors
WHERE nationality = 'Россия'
  AND last_name LIKE 'В%';

Задание 3 

SELECT 
    b.book_id,
    b.title,
    b.publish_year,
    b.page_count,
    b.publisher,
    a.author_id,
    a.last_name,
    a.first_name,
    a.middle_name
INTO books_90s
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE b.publish_year BETWEEN 1990 AND 1999
  AND b.page_count > 200;

Задание 4

INSERT INTO books_90s (book_id, title, publish_year, page_count, publisher, author_id, last_name, first_name, middle_name)
SELECT 
    b.book_id,
    b.title,
    b.publish_year,
    b.page_count,
    b.publisher,
    a.author_id,
    a.last_name,
    a.first_name,
    a.middle_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE b.publish_year BETWEEN 1980 AND 1989;

Задание 5

UPDATE books_90s
SET publish_year = 1996
WHERE publish_year = 1995;

Задание 6

DELETE FROM books_90s
WHERE last_name LIKE 'А%';

Задание 7

SELECT 
    a.last_name,
    a.first_name,
    a.middle_name,
    COUNT(b.book_id) AS books_count
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.last_name, a.first_name, a.middle_name
ORDER BY books_count DESC;