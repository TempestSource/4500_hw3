SELECT hex, cname FROM color c
WHERE NOT EXISTS (
    SELECT fname FROM flavorOf
    WHERE csname = 'gruvbox'
    EXCEPT
        SELECT cof.fname FROM colorOf cof
        WHERE cof.hex = c.hex
)

WITH modes AS (
    SELECT fname, CASE
        WHEN SUBSTRING(c.hex,4,1) BETWEEN '0' AND '9' THEN 'Dark Mode'
        WHEN SUBSTRING(c.hex,4,1) BETWEEN 'a' AND 'f' THEN 'Light Mode'
        ELSE 'Unspecified'
        END AS isDarkMode
    FROM colorOf co JOIN color c ON co.hex = c.hex
    WHERE cname = 'bg' OR cname = 'Base'
    )
SELECT isDarkMode, COUNT(*) FROM modes
GROUP BY isDarkMode
