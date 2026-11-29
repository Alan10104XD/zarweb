# Migraciones

El backend de `api.zarpemos.online` no está en este repo: vive en el servidor,
en `/home/ubuntu/zarweb/backend/`. El `backend/api.py` de acá es una versión
anterior. Cada cambio de esquema hay que aplicarlo a mano allá.

| Fecha | Cambio | Estado |
|---|---|---|
| 2026-08-07 | `observaciones TEXT` en `alumnos` | Aplicada (BD + `api.py` + servicio reiniciado) |
| 2026-10-03 | `ruc VARCHAR(30)` en `alumnos` | Aplicada (BD + `api.py` + servicio reiniciado) |
| 2026-11-28 | Tabla `grupos` y `grupo_id` en `alumnos` | Aplicada (BD + `api.py` + servicio reiniciado) |
