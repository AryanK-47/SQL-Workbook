SELECT name, score
FROM (
    SELECT
        name,
        score,
        RANK() OVER (ORDER BY score DESC) AS rnk
    FROM Scores
)
WHERE rnk <= 3
ORDER BY score DESC, name ASC;