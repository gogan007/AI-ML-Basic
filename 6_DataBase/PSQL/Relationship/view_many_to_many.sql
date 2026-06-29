SELECT
    e.enroll_id,
    s.s_name,
    c.c_name,
    c.fee,
    e.enroll_date
FROM enrollment e
JOIN students s ON e.s_id = s.s_id
JOIN courses c ON e.c_id = c.c_id;