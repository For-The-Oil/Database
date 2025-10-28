-- ====================================================
-- Destroy Script
-- ====================================================

-- Destroy the INDEX
DROP INDEX IF EXISTS idx_users_email;
DROP INDEX IF EXISTS idx_users_uuid;
DROP INDEX IF EXISTS idx_decks_user_id;


-- Destroy the TABLE
DROP TABLE IF EXISTS deck CASCADE;
DROP TABLE IF EXISTS users CASCADE;