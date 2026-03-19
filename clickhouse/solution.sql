-- Решение заданий по ClickHouse

-- 1. Создание таблицы
CREATE TABLE IF NOT EXISTS server_logs
(
    user_id UInt32,
    endpoint String,
    response_time_ms UInt16,
    timestamp DateTime,
    status_code UInt16
) ENGINE = MergeTree()
PARTITION BY toYYYYMM(timestamp)
ORDER BY (endpoint,timestamp);

-- 2. Загрузка данных из CSV
-- Подсказка: можно использовать clickhouse-client с параметром --query
-- Пример команды (выполняется в терминале):
-- cat server_logs.csv | clickhouse-client --query="INSERT INTO server_logs FORMAT CSVWithNames"


-- 3. Запрос: Топ-5 самых медленных endpoint'ов (по среднему времени ответа)
SELECT
    endpoint,
    ROUND(AVG(response_time_ms), 2) as avg_time_resp
FROM server_logs
GROUP BY endpoint
ORDER BY avg_time_resp DESC
LIMIT 5;


-- 4. Запрос: Количество запросов по часам за весь период в логах
SELECT
    toHour(timestamp) as hour,
    COUNT(*) as count_resp
FROM server_logs
GROUP BY hour
ORDER BY hour;


-- 5. Запрос: Процент ошибок (status_code >= 400) для каждого endpoint'а
SELECT
    endpoint,
    ROUND(countIf(status_code >= 400) / COUNT(*) * 100,2) as error_percent
FROM server_logs
GROUP BY endpoint;