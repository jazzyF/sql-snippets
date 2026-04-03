SELECT f, x, y
FROM pc
WHERE t = 'foo' AND s = 'V' AND p = 'MP'

UNION ALL

SELECT f, x, y
FROM pc
WHERE t = 'foo' AND s = 'DEF' AND p = 'MP'
  AND NOT EXISTS (
    SELECT 1 FROM pc WHERE t = 'foo' AND s = 'V' AND p = 'MP'
  )
