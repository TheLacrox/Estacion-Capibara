<!-- SPDX-FileCopyrightText: 2026 Capibara Station Contributors -->
<!-- SPDX-License-Identifier: AGPL-3.0-or-later -->

# Estación Capibara

Fork de Goob Station / Space Station 14. C# 14, .NET 10, ECS de RobustToolbox.
Trabaja desde la raíz que contiene `SpaceStation14.slnx`.
Consulta [CLAUDE.md](CLAUDE.md) para los detalles compartidos de arquitectura, pruebas y despliegue.
Mantén allí el inventario de cambios en archivos de Goob. Conserva la configuración de Claude Code.

## Git y GitHub

- Empieza con `git status --short --branch` y `git remote -v`. Conserva los cambios ajenos.
  `RobustToolbox/` es un submódulo. No lo edites, limpies ni actualices como parte de cambios de contenido.
- El único destino de escritura es `TheLacrox/Estacion-Capibara` (`origin`).
  `Goob-Station/Goob-Station` (`upstream`) es de **solo lectura**. Se permite traer e integrar cambios
  localmente. Nunca hagas push, abras PR o incidencias, comentes, revises ni fusiones en Goob.
- Para trabajo nuevo, usa una rama desde `origin/master` actualizado. Respeta las ramas de trabajo existentes.
  `master` está protegida. Los cambios entran por PR. No publiques ni despliegues sin autorización.
- T3 `pull_request_create` puede elegir el repositorio padre. No lo uses aquí. Para una PR autorizada,
  usa `gh pr create --repo TheLacrox/Estacion-Capibara --base master --head <rama>` y enlaza su URL en T3.
  En otras escrituras fija también el fork explícitamente. Si la herramienta no permite verificarlo, detente.
- En clones nuevos, comprueba `gh repo set-default --view` y `git remote get-url --push upstream` si existe.
  Las protecciones locales se configuran con `gh repo set-default TheLacrox/Estacion-Capibara` y
  `git remote set-url --push upstream NO_PUSH__Goob-Station_is_read-only`.
- En Codex local, revisa [el hook](.codex/hooks.json) y [su código](.claude/hooks/block_upstream_writes.py)
  con `/hooks` al abrir el proyecto de confianza. Hasta su aprobación el hook se omite.
  Las reglas anteriores se aplican siempre, también en entornos sin hooks. Nunca eludas un bloqueo.
  Valida el filtro con `python -I .codex/test_upstream_guard.py`. Las llamadas a Git y GitHub se simulan.

## Desarrollo

- Aísla cada funcionalidad en `_Capibara/<Feature>/` dentro de cada capa.
  `Content.Shared` contiene componentes de datos, eventos, prototipos y mensajes de red.
  `Content.Server` valida acciones y controla el estado. `Content.Client` contiene XAML, BUI y entrada.
  Busca ejemplos en `_Capibara/Economy/`. Revisa todas las partes de clases parciales antes de añadir dependencias.
- Coloca YAML en `Resources/Prototypes/_Capibara/`, sprites en `Resources/Textures/_Capibara/` y guías
  en `Resources/ServerInfo/Guidebook/_Capibara/` con registro en `Resources/Prototypes/_Capibara/Guidebook/`.
  Añade textos Fluent en **ambos** directorios `Resources/Locale/{en-US,es-ES}/_Capibara/` con claves
  y variables coincidentes. Usa `ent-{EntityId}` para nombres de entidades.
- Si necesitas tocar Goob, prefiere emitir un evento y resolverlo en un sistema de Capibara.
  Haz cambios mínimos, marca las adiciones con `Capibara`, añade entradas al final de las listas y
  actualiza la tabla de archivos afectados en [CLAUDE.md](CLAUDE.md). Evita reformateos generales.
- Sigue `.editorconfig` y las cabeceras SPDX del proyecto. En C# usa cuatro espacios, llaves Allman,
  namespaces de archivo, `var` y campos privados `_camelCase`.
- Para departamentos de una identificación usa `IdCardComponent.JobDepartments` (incluye mandos).
  Para botones dinámicos usa `Button.OnPressed`. Para interacción con una entidad usa `InteractUsingEvent`.

## Comandos desde la raíz

En un clon nuevo ejecuta `python RUN_THIS.py` para preparar los submódulos.
Comprueba el SDK con `dotnet --version` y [global.json](global.json). Si hay ejecutables bloqueados,
localiza el servidor o cliente de este checkout antes de recompilar. Respeta las sesiones del usuario.

```powershell
dotnet build SpaceStation14.slnx -c DebugOpt
dotnet test Content.IntegrationTests/Content.IntegrationTests.csproj -c DebugOpt --filter "FullyQualifiedName~Tests._Capibara."
dotnet test Content.Tests/Content.Tests.csproj -c DebugOpt
dotnet run --project Content.YAMLLinter/Content.YAMLLinter.csproj -c DebugOpt
dotnet run --project Content.Server/Content.Server.csproj -c DebugOpt
dotnet run --project Content.Client/Content.Client.csproj -c DebugOpt
```

- Todo cambio de comportamiento jugable requiere una prueba de integración sin interfaz gráfica en
  `Content.IntegrationTests/Tests/_Capibara/<Feature>/`. Solo se exceptúan ajustes de datos sin cambios de lógica.
  Extiende `InteractionTest` como en
  [CapibaraAtmInteractionTest](Content.IntegrationTests/Tests/_Capibara/Economy/CapibaraAtmInteractionTest.cs).
  Simula acciones reales. Comprueba el resultado correcto y que los casos rechazados dejan el estado intacto.
  Para BUI, da energía a la máquina, llama a `Activate()` y comprueba `IsUiOpen` antes de `SendBui`.
- Ejecuta la prueba tras cada cambio. Para aislarla sustituye `Tests._Capibara.` por el nombre de la clase.
  Comprueba que se ejecutaron casos y que pasaron antes de dar la funcionalidad por terminada.
  Si cambias prototipos ejecuta también el linter YAML. Para toda la suite de integración omite `--filter`.
- Para sincronizaciones consulta [UPSTREAM_SYNC_TESTPLAN.md](UPSTREAM_SYNC_TESTPLAN.md).
  Para Docker, Redis, TTS y Dokploy consulta [docs/deploy-dokploy.md](docs/deploy-dokploy.md).
  No incluyas credenciales, datos locales ni configuraciones privadas en cambios o informes.
