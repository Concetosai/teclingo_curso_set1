DROP TABLE IF EXISTS user_progress;
DROP TABLE IF EXISTS activity_log;

CREATE TABLE user_progress (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id TEXT NOT NULL DEFAULT 'default_user',
  subtopic_id TEXT NOT NULL,
  skill TEXT NOT NULL,
  score NUMERIC NOT NULL DEFAULT 0,
  attempts INT NOT NULL DEFAULT 1,
  world TEXT NOT NULL DEFAULT 'tecnm',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, subtopic_id, skill)
);

ALTER TABLE user_progress DISABLE ROW LEVEL SECURITY;

CREATE TABLE activity_log (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id TEXT NOT NULL DEFAULT 'default_user',
  action TEXT NOT NULL,
  details JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE activity_log DISABLE ROW LEVEL SECURITY;
