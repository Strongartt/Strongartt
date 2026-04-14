# Base técnica inicial — Proyecto de tesis (React + ASP.NET Core + PostgreSQL)

Este repositorio deja preparada la **base técnica** para iniciar el desarrollo de una tesis de software con buenas prácticas desde el día 1.

## Stack definido

- **Frontend:** React
- **Backend:** ASP.NET Core Web API
- **Base de datos:** PostgreSQL
- **CI/CD inicial:** GitHub Actions

## 1) Herramientas a instalar

### Requeridas

1. **Git** (>= 2.40)
2. **Node.js LTS** (>= 20) + npm
3. **.NET SDK** (>= 8.0)
4. **Docker + Docker Compose**
5. **PostgreSQL cliente** (opcional, recomendado: `psql`)
6. **Editor** (recomendado: VS Code + extensiones C#, ESLint, Prettier)

### Verificación rápida

```bash
git --version
node -v
npm -v
dotnet --version
docker --version
docker compose version
```

---

## 2) Arquitectura base recomendada

### Estructura de carpetas (monorepo)

```text
.
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── deploy-staging.yml
├── backend/
│   ├── src/
│   │   ├── Thesis.Api/
│   │   ├── Thesis.Application/
│   │   ├── Thesis.Domain/
│   │   └── Thesis.Infrastructure/
│   └── tests/
│       └── Thesis.Api.Tests/
├── frontend/
│   ├── src/
│   ├── public/
│   └── package.json
├── docs/
│   ├── architecture.md
│   └── git-workflow.md
├── docker-compose.yml
├── .env.example
└── README.md
```

### Patrón de backend sugerido

Usar **Clean Architecture + CQRS ligero**:

- **Domain:** entidades, reglas de negocio puras.
- **Application:** casos de uso, DTOs, validaciones, contratos.
- **Infrastructure:** acceso a datos (EF Core/Npgsql), servicios externos.
- **Api:** controladores/endpoints, configuración y DI.

Beneficios para tesis:
- separa responsabilidades,
- facilita pruebas,
- escala por módulos sin acoplar toda la solución.

---

## 3) Inicialización desde cero (paso a paso)

> Ejecutar en la raíz del repositorio.

### 3.1 Crear frontend React (Vite)

```bash
npm create vite@latest frontend -- --template react
cd frontend
npm install
cd ..
```

### 3.2 Crear backend ASP.NET Core + capas

```bash
mkdir -p backend/src backend/tests
cd backend

dotnet new sln -n Thesis

dotnet new webapi -n Thesis.Api -o src/Thesis.Api
dotnet new classlib -n Thesis.Application -o src/Thesis.Application
dotnet new classlib -n Thesis.Domain -o src/Thesis.Domain
dotnet new classlib -n Thesis.Infrastructure -o src/Thesis.Infrastructure
dotnet new xunit -n Thesis.Api.Tests -o tests/Thesis.Api.Tests

dotnet sln Thesis.sln add src/Thesis.Api src/Thesis.Application src/Thesis.Domain src/Thesis.Infrastructure tests/Thesis.Api.Tests

# Referencias entre capas
dotnet add src/Thesis.Api reference src/Thesis.Application src/Thesis.Infrastructure
dotnet add src/Thesis.Application reference src/Thesis.Domain
dotnet add src/Thesis.Infrastructure reference src/Thesis.Application src/Thesis.Domain
dotnet add tests/Thesis.Api.Tests reference src/Thesis.Api

# Paquetes para PostgreSQL + EF Core
dotnet add src/Thesis.Infrastructure package Microsoft.EntityFrameworkCore
dotnet add src/Thesis.Infrastructure package Npgsql.EntityFrameworkCore.PostgreSQL
dotnet add src/Thesis.Infrastructure package Microsoft.EntityFrameworkCore.Design

dotnet restore
cd ..
```

### 3.3 Levantar PostgreSQL local con Docker

```bash
docker compose up -d postgres
```

### 3.4 Configurar conexión inicial en backend

En `backend/src/Thesis.Api/appsettings.Development.json` usar:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Host=localhost;Port=5432;Database=thesis_db;Username=thesis_user;Password=thesis_pass"
  }
}
```

En `Program.cs` (API):

```csharp
builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseNpgsql(builder.Configuration.GetConnectionString("DefaultConnection")));
```

### 3.5 Comandos mínimos para levantar localmente

```bash
# Base de datos
docker compose up -d postgres

# Backend
cd backend/src/Thesis.Api
dotnet run

# Frontend (otra terminal)
cd frontend
npm run dev
```


### 3.6 Alternativa rápida con scripts del repositorio

```bash
# Frontend
./scripts/bootstrap-frontend.sh

# Backend
./scripts/bootstrap-backend.sh
```

---

## 4) Estrategia de ramas Git (producción / pruebas / desarrollo)

Se recomienda usar un flujo tipo **GitFlow simplificado**:

- `main` → **producción** (solo código estable desplegable)
- `staging` → **pruebas/QA** (pre-producción)
- `develop` → **integración de desarrollo**
- `feature/*` → nuevas funcionalidades
- `hotfix/*` → correcciones urgentes de producción
- `release/*` → estabilización antes de pasar a `main`

### Crear ramas base

```bash
git checkout -b main
git checkout -b develop
git checkout -b staging
git checkout develop
```

### Flujo de trabajo recomendado

1. Crear rama desde `develop`:
   ```bash
   git checkout develop
   git pull
   git checkout -b feature/auth-login
   ```
2. Commits pequeños y descriptivos (convencional):
   - `feat: add login form skeleton`
   - `fix: resolve cors policy in api`
3. Push y PR `feature/* -> develop`.
4. Cuando hay hito de pruebas: PR `develop -> staging`.
5. Cuando QA aprueba: PR `staging -> main` (tag de versión).
6. Si hay urgencia en producción: `hotfix/*` desde `main`, merge a `main` y back-merge a `develop/staging`.

---

## 5) CI/CD inicial con GitHub Actions

### Workflows mínimos al inicio

1. **CI (`ci.yml`)**
   - Trigger: `push` y `pull_request` a `develop`, `staging`, `main`.
   - Verifica:
     - instalación frontend,
     - build frontend,
     - restore/build/test backend.

2. **Deploy Staging (`deploy-staging.yml`)**
   - Trigger: `push` a `staging`.
   - Ejecuta validaciones y deja un hook para despliegue futuro (Render/Azure/AWS).

3. *(Opcional más adelante)* **Deploy Production** en `main` con aprobación manual.

---

## 6) Resultado esperado de esta etapa

Con esta base tendrás:

- stack tecnológico definido,
- arquitectura limpia preparada para crecer por módulos,
- conexión inicial a PostgreSQL,
- estrategia Git clara para tesis académica/profesional,
- pipeline automático para validar compilación y pruebas.

No se desarrollan aún módulos de negocio completos; solo la base sólida para comenzar.

