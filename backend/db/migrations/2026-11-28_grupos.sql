-- ============================================================
--  Grupos de alumnos
--  - Tabla `grupos` (nombre único, descripción, días y horario)
--  - alumnos.grupo_id: cada alumno está en un grupo como máximo.
--    Al borrar un grupo, sus alumnos quedan sin grupo.
--
--  Aplicar ANTES de desplegar el api.py que usa grupos.
--
--  ANTES de correr:
--      sudo -u postgres pg_dump gestion_alumnos > backup_pre_grupos.sql
--
--  Ejecutar:
--      sudo -u postgres psql -v ON_ERROR_STOP=1 -d gestion_alumnos -f 2026-11-28_grupos.sql
-- ============================================================

BEGIN;

CREATE TABLE IF NOT EXISTS grupos (
    id              SERIAL          PRIMARY KEY,
    nombre          VARCHAR(120)    NOT NULL,
    descripcion     TEXT,
    horario         VARCHAR(200),
    creado_en       TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
    actualizado_en  TIMESTAMPTZ     NOT NULL DEFAULT NOW()
);
CREATE UNIQUE INDEX IF NOT EXISTS idx_grupos_nombre ON grupos(LOWER(nombre));

ALTER TABLE alumnos
    ADD COLUMN IF NOT EXISTS grupo_id INTEGER REFERENCES grupos(id) ON DELETE SET NULL;
CREATE INDEX IF NOT EXISTS idx_alumnos_grupo ON alumnos(grupo_id);

DROP TRIGGER IF EXISTS trg_grupos_actualizado_en ON grupos;
CREATE TRIGGER trg_grupos_actualizado_en
BEFORE UPDATE ON grupos
FOR EACH ROW EXECUTE FUNCTION fn_set_actualizado_en();

GRANT ALL ON TABLE    grupos        TO zarweb_app;
GRANT ALL ON SEQUENCE grupos_id_seq TO zarweb_app;

COMMIT;
