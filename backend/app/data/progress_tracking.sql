-- ==========================================
-- TABLA: PROGRESO DEL ESTUDIANTE
-- Ejecutar TODO este bloque en SQL Editor
-- ==========================================

-- 1. Eliminar tabla vieja si existe (para recrear limpia)
DROP TABLE IF EXISTS user_progress CASCADE;

-- 2. Crear tabla de progreso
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

-- 3. Deshabilitar RLS
ALTER TABLE user_progress DISABLE ROW LEVEL SECURITY;

-- 4. Limpiar activity_log y recrear
DROP TABLE IF EXISTS activity_log CASCADE;

CREATE TABLE activity_log (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id TEXT NOT NULL DEFAULT 'default_user',
  action TEXT NOT NULL,
  details JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE activity_log DISABLE ROW LEVEL SECURITY;

SELECT '✅ user_progress y activity_log creadas correctamente.' AS status;
