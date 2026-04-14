# Arquitectura propuesta (inicio)

## Enfoque

Se propone **Clean Architecture** para mantener el sistema desacoplado y escalable.

## Capas

- **Thesis.Domain**: entidades, value objects, reglas de negocio.
- **Thesis.Application**: casos de uso, contratos, DTOs, validaciones.
- **Thesis.Infrastructure**: persistencia (EF Core + PostgreSQL), implementación de repositorios/servicios.
- **Thesis.Api**: endpoints HTTP, autenticación, configuración, DI.

## Reglas de dependencia

- Domain no depende de nadie.
- Application depende de Domain.
- Infrastructure depende de Application/Domain.
- Api depende de Application/Infrastructure.

## Persistencia

- ORM: Entity Framework Core
- Proveedor: Npgsql
- Migraciones en Infrastructure.

