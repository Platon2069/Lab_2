SELECT 
    a.last_name,
    a.first_name,
    a.middle_name,
    COUNT(b.book_id) AS books_count
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.last_name, a.first_name, a.middle_name
ORDER BY books_count DESC;