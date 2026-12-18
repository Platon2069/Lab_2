1. Выбрать все книги, выпущенные в 90-х годах, объемом более 200 страниц.

SELECT *
FROM books
WHERE publish_year BETWEEN 1990 AND 1999
  AND page_count > 200;

2. Выбрать всех отечественных авторов с фамилией на букву «В». 

SELECT *
FROM authors
WHERE nationality = 'Россия'
  AND last_name LIKE 'В%';

3. Создать таблицу, содержащую данные 1 запроса с указанием авторов. 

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

4. Добавить в созданную таблицу книги, выпущенные в 80-х годах. 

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
WHERE b.publish_year BETWEEN 1980 AND 1989
  AND b.book_id NOT IN (SELECT book_id FROM books_90s);

5. В созданной таблице для всех книг 1995 года изменить год издания на 1996. 

UPDATE books_90s
SET publish_year = 1996
WHERE publish_year = 1995;

6. Удалить из созданной таблицы записи для всех книг, фамилии авторов которых 
начинаются на букву «А».

DELETE FROM books_90s
WHERE last_name LIKE 'А%';

7. Посчитать, сколько книг каждого автора хранится в библиотеке. 

SELECT
    a.author_id,
    a.last_name,
    a.first_name,
    a.middle_name,
    COUNT(b.book_id) AS books_count
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.last_name, a.first_name, a.middle_name
ORDER BY books_count DESC;
