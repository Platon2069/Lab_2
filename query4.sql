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