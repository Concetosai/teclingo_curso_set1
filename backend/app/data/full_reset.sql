-- PASO 1: Eliminar todo
DROP POLICY IF EXISTS "Allow all" ON user_progress;
DROP POLICY IF EXISTS "Allow all" ON activity_log;
DROP POLICY IF EXISTS "user_progress_policy" ON user_progress;
DROP POLICY IF EXISTS "activity_log_policy" ON activity_log;

ALTER TABLE user_progress DISABLE ROW LEVEL SECURITY;
ALTER TABLE activity_log DISABLE ROW LEVEL SECURITY;

-- PASO 2: Recrear user_progress limpio
DROP TABLE IF EXISTS user_progress CASCADE;
CREATE TABLE user_progress (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id TEXT NOT NULL,
  subtopic_id TEXT NOT NULL,
  skill TEXT NOT NULL,
  score NUMERIC NOT NULL DEFAULT 0,
  attempts INT NOT NULL DEFAULT 1,
  world TEXT NOT NULL DEFAULT 'tecnm',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, subtopic_id, skill)
);
ALTER TABLE user_progress DISABLE ROW LEVEL SECURITY;

-- PASO 3: Recrear activity_log limpio
DROP TABLE IF EXISTS activity_log CASCADE;
CREATE TABLE activity_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id TEXT NOT NULL,
  action TEXT NOT NULL,
  details JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
ALTER TABLE activity_log DISABLE ROW LEVEL SECURITY;

-- PASO 4: Refrescar cache
NOTIFY pgrst, 'reload schema';
