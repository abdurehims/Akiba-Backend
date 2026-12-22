SELECT
    u.email,
    COUNT(d.id) AS doc_count
FROM
    users u
    LEFT JOIN documents d ON d.author_id = u.id
GROUP BY
    u.id,
    u.email
ORDER BY
    doc_count DESC,
    u.email;

-- for the three
SELECT
    t.name AS tag,
    COUNT(dt.document_id) AS times_used
FROM
    tags t
    JOIN document_tags dt ON dt.tag_id = t.id
GROUP BY
    t.id,
    t.name
ORDER BY
    times_used DESC,
    t.name;

-- for second
SELECT
    c.name AS category,
    COUNT(d.id) AS doc_count
FROM
    categories c
    LEFT JOIN documents d ON d.category_id = c.id
GROUP BY
    c.id,
    c.name
ORDER BY
    doc_count DESC,
    c.name;

-- forth
SELECT
    u.email,
    COUNT(d.id) AS doc_count
FROM
    users u
    JOIN documents d ON d.author_id = u.id
GROUP BY
    u.id,
    u.email
HAVING
    COUNT(d.id) > 3
ORDER BY
    doc_count DESC;

-- for five 
SELECT
    u.email,
    COUNT(d.id) AS total_docs,
    COUNT(*) FILTER (
        WHERE
            d.is_published IS TRUE
    ) AS published_docs,
    COUNT(*) FILTER (
        WHERE
            d.is_published IS FALSE
    ) AS draft_docs
FROM
    users u
    LEFT JOIN documents d ON d.author_id = u.id
GROUP BY
    u.id,
    u.email
ORDER BY
    total_docs DESC,
    u.email;