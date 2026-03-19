CREATE KEYSPACE IF NOT EXISTS hw
    WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE hw;
-- не сортируем по post_id так как поле только для уникальности
CREATE TABLE post_by_user(
    user_id INT,
    created_at TIMESTAMP,
    content    TEXT,
    post_id INT,
    username TEXT,
    PRIMARY KEY (user_id,created_at,post_id)
) WITH CLUSTERING ORDER BY (created_at DESC);


-- аналогично с post_id
-- ключ портицирования объединен, в силу того что оба поля по одиночке
-- давали бы плохие по размеру партиции
CREATE TABLE post_by_topic_and_day(
    topic_id INT,
    day DATE,
    user_id INT,
    created_at TIMESTAMP,
    post_id INT,
    username TEXT,
    PRIMARY KEY ((topic_id,day),created_at,post_id)
) WITH CLUSTERING ORDER BY (created_at DESC);


SELECT post_id, content, created_at
FROM post_by_user
WHERE user_id = 1;

SELECT post_id, content, created_at, username
FROM post_by_user
WHERE user_id = 1
LIMIT 1;

SELECT post_id, content, created_at
FROM post_by_user
WHERE user_id = 1
  AND created_at > '2026-03-19 00:00:00+0000';

SELECT user_id, username, post_id, created_at
FROM post_by_topic_and_day
WHERE topic_id = 1
  AND day = '2026-03-19';