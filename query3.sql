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
