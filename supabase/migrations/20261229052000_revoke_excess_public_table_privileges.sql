-- Applied to Supabase project eqndbuzrqrvrwzrtupqd on 2026-12-29.
-- Remove privileges that bypass RLS or are unnecessary for browser clients.
REVOKE TRUNCATE, TRIGGER, REFERENCES ON ALL TABLES IN SCHEMA public
  FROM PUBLIC, anon, authenticated;

-- Prevent future tables created by the postgres migration owner from
-- inheriting broad browser-role privileges by default.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  REVOKE ALL ON TABLES FROM PUBLIC, anon, authenticated;
