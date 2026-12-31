-- Prefer importing the original tables if existing subscribers are needed.
CREATE TABLE IF NOT EXISTS swisskitchen_es_emaillist (
  es_email_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  es_email_name VARCHAR(100) NOT NULL,
  es_email_mail VARCHAR(190) NOT NULL UNIQUE,
  es_email_status VARCHAR(30) NOT NULL,
  es_email_created DATETIME NOT NULL,
  es_email_viewcount INT NOT NULL DEFAULT 0,
  es_email_group VARCHAR(100) NOT NULL,
  es_email_guid VARCHAR(64) NOT NULL
) DEFAULT CHARSET=utf8mb4;
