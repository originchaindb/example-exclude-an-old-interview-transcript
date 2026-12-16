-- Exclude an old interview transcript
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.interviews (id TEXT PRIMARY KEY, body TEXT, edition BIGINT);

INSERT INTO unishop.interviews VALUES ('A', 'ocean interview', 1), ('B', 'ocean interview', 2), ('C', 'forest interview', 3);

SELECT id, edition
FROM unishop.interviews
WHERE body LIKE '%ocean%'
ORDER BY edition;

SELECT id, edition
FROM unishop.interviews
WHERE body LIKE '%ocean%'
ORDER BY edition DESC LIMIT 1;
