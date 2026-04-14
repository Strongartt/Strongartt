#!/usr/bin/env bash
set -euo pipefail

mkdir -p backend/src backend/tests
cd backend

dotnet new sln -n Thesis

dotnet new webapi -n Thesis.Api -o src/Thesis.Api
dotnet new classlib -n Thesis.Application -o src/Thesis.Application
dotnet new classlib -n Thesis.Domain -o src/Thesis.Domain
dotnet new classlib -n Thesis.Infrastructure -o src/Thesis.Infrastructure
dotnet new xunit -n Thesis.Api.Tests -o tests/Thesis.Api.Tests

dotnet sln Thesis.sln add \
  src/Thesis.Api/Thesis.Api.csproj \
  src/Thesis.Application/Thesis.Application.csproj \
  src/Thesis.Domain/Thesis.Domain.csproj \
  src/Thesis.Infrastructure/Thesis.Infrastructure.csproj \
  tests/Thesis.Api.Tests/Thesis.Api.Tests.csproj

dotnet add src/Thesis.Api/Thesis.Api.csproj reference \
  src/Thesis.Application/Thesis.Application.csproj \
  src/Thesis.Infrastructure/Thesis.Infrastructure.csproj

dotnet add src/Thesis.Application/Thesis.Application.csproj reference \
  src/Thesis.Domain/Thesis.Domain.csproj

dotnet add src/Thesis.Infrastructure/Thesis.Infrastructure.csproj reference \
  src/Thesis.Application/Thesis.Application.csproj \
  src/Thesis.Domain/Thesis.Domain.csproj

dotnet add tests/Thesis.Api.Tests/Thesis.Api.Tests.csproj reference src/Thesis.Api/Thesis.Api.csproj

dotnet add src/Thesis.Infrastructure/Thesis.Infrastructure.csproj package Microsoft.EntityFrameworkCore
dotnet add src/Thesis.Infrastructure/Thesis.Infrastructure.csproj package Npgsql.EntityFrameworkCore.PostgreSQL
dotnet add src/Thesis.Infrastructure/Thesis.Infrastructure.csproj package Microsoft.EntityFrameworkCore.Design

dotnet restore Thesis.sln
