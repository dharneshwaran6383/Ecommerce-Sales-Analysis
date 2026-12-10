
CREATE DATABASE IF NOT EXISTS enbd_stock;
USE enbd_stock;
DROP TABLE IF EXISTS stock_prices;
CREATE TABLE stock_prices (
  trade_date DATE PRIMARY KEY,
  close_price DECIMAL(8,2), open_price DECIMAL(8,2),
  high_price DECIMAL(8,2), low_price DECIMAL(8,2),
  change_pct DECIMAL(6,2), volume BIGINT
);
USE enbd_stock;
SELECT COUNT(*) FROM stock_prices;
USE enbd_stock;

-- 1. Daily return
SELECT trade_date, close_price,
  ROUND((close_price / LAG(close_price) OVER (ORDER BY trade_date) - 1) * 100, 2) AS daily_return_pct
FROM stock_prices;

-- 2. 30-day moving average
SELECT trade_date, close_price,
  ROUND(AVG(close_price) OVER (ORDER BY trade_date ROWS BETWEEN 29 PRECEDING AND CURRENT ROW), 2) AS ma_30
FROM stock_prices;

-- 3. Yearly summary
SELECT YEAR(trade_date) AS yr, MIN(close_price) AS low, MAX(close_price) AS high, ROUND(AVG(volume)) AS avg_volume
FROM stock_prices GROUP BY YEAR(trade_date) ORDER BY yr;

-- 4. Top 10 best days
SELECT trade_date, change_pct FROM stock_prices ORDER BY change_pct DESC LIMIT 10;

-- 5. Drawdown from running peak
SELECT trade_date, close_price,
  ROUND((close_price / MAX(close_price) OVER (ORDER BY trade_date) - 1) * 100, 2) AS drawdown_pct
FROM stock_prices;

-- 6. Volume spikes (more than 2x the previous 30-day average)
SELECT * FROM (
  SELECT trade_date, volume,
    AVG(volume) OVER (ORDER BY trade_date ROWS BETWEEN 30 PRECEDING AND 1 PRECEDING) AS avg_30d_volume
  FROM stock_prices) t
WHERE volume > 2 * avg_30d_volume;












