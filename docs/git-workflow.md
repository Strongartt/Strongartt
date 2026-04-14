# Flujo Git recomendado

## Ramas permanentes

- `main`: rama de producción.
- `staging`: rama de pruebas/QA.
- `develop`: rama de integración.

## Ramas temporales

- `feature/<nombre>`: nuevas funcionalidades.
- `release/<version>`: estabilización previa a producción.
- `hotfix/<nombre>`: corrección urgente sobre producción.

## Política de merges

1. `feature/*` -> `develop` vía Pull Request.
2. `develop` -> `staging` cuando se consolida un bloque funcional.
3. `staging` -> `main` cuando QA aprueba.
4. `hotfix/*` nace en `main` y luego se backport a `staging` y `develop`.

## Convención de commits

- `feat:` nueva funcionalidad.
- `fix:` corrección de error.
- `chore:` mantenimiento.
- `docs:` documentación.
- `refactor:` cambios estructurales sin alterar comportamiento.

