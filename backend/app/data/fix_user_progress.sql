DO $$ BEGIN
  DROP POLICY IF EXISTS "Allow all" ON user_progress;
EXCEPTION WHEN others THEN NULL;
END $$;

DO $$ BEGIN
  DROP POLICY IF EXISTS "user_progress_policy" ON user_progress;
EXCEPTION WHEN others THEN NULL;
END $$;

ALTER TABLE user_progress DISABLE ROW LEVEL SECURITY;
ALTER TABLE user_progress DROP CONSTRAINT IF EXISTS user_progress_user_id_key;

ALTER TABLE user_progress DROP COLUMN IF EXISTS user_id;
ALTER TABLE user_progress ADD COLUMN user_id TEXT NOT NULL DEFAULT 'default_user';

ALTER TABLE user_progress ADD COLUMN IF NOT EXISTS subtopic_id TEXT NOT NULL DEFAULT '';
ALTER TABLE user_progress ADD COLUMN IF NOT EXISTS skill TEXT NOT NULL DEFAULT '';
ALTER TABLE user_progress ADD COLUMN IF NOT EXISTS score NUMERIC NOT NULL DEFAULT 0;
ALTER TABLE user_progress ADD COLUMN IF NOT EXISTS attempts INT NOT NULL DEFAULT 1;
ALTER TABLE user_progress ADD COLUMN IF NOT EXISTS world TEXT NOT NULL DEFAULT 'tecnm';
ALTER TABLE user_progress ADD COLUMN IF NOT EXISTS created_at TIMESTAMPTZ DEFAULT NOW();

DO $$ BEGIN
  ALTER TABLE user_progress ADD CONSTRAINT unique_user_subtopic_skill UNIQUE (user_id, subtopic_id, skill);
EXCEPTION WHEN others THEN NULL;
END $$;
