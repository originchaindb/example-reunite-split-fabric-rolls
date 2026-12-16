-- Reunite split fabric rolls
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.rolls (id TEXT PRIMARY KEY, lot TEXT, metres BIGINT);

INSERT INTO unishop.rolls VALUES ('A', 'D1', 7), ('B', 'D2', 12), ('C', 'D1', 8);

SELECT id, lot
FROM unishop.rolls
WHERE id = 'A';

SELECT a.id, b.id, b.metres
FROM unishop.rolls a
JOIN unishop.rolls b ON a.lot = b.lot
WHERE a.id = 'A'
AND b.id <> a.id;
