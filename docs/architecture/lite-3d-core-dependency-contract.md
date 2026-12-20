# lite_3d_core dependency contract

## Status

**Canonical source identified; workspace dependency remains path-based.**

The authoritative engine package is https://github.com/andalus-ai/lite_3d_core. Its main branch contains the standalone Flutter package and public entrypoint at lib/lite_3d_core.dart.

Both tenun_3d_core and tenun_3d currently declare the sibling dependency:

    lite_3d_core:
      path: ../lite_3d_core

This is a coordinated multi-repository workspace contract. A clean checkout must include all sibling repositories at the documented relative paths. Do not silently replace this with an unpinned Git branch or hosted dependency until a release/versioning decision is made.

## Ownership boundary

- lite_3d_core owns generic 3D engine primitives: scene graph, vectors, meshes, materials, camera/light models, ECS, geometry utilities, animation primitives, and backend abstractions.
- tenun_3d_core owns chart-specific compilation, chart layouts, chart data binding, chart interactions, chart materials, and lifecycle integration.
- tenun_3d owns chart widgets and Flutter viewer integration.

Keep each engine primitive authoritative in lite_3d_core. Do not duplicate scene/ECS/geometry/material types in the Tenun packages. Chart-specific behavior must not leak down into the generic engine package.

## Integration evidence

- tenun_3d_core/lib/compiler/chart_compiler.dart imports package:lite_3d_core/lite_3d_core.dart.
- The chart compiler uses Scene3D, Entity, Bounds, Material3D, MeshBuilder, GeometryCache, Vec3, and ECS components from the engine package.
- lite_3d_core exposes its public API through lib/lite_3d_core.dart.
- Presence of source files or exports does not by itself establish that every advertised backend, renderer, or advanced feature is implemented or production-ready.

## Dependency and release policy

1. Keep the sibling path dependency for the current coordinated workspace unless a separate release milestone explicitly changes it.
2. Document the required checkout layout and bootstrap commands in workspace/example documentation.
3. Before publishing or switching to a Git dependency, define package versioning, compatibility constraints, release tags, and a reproducible pinning policy.
4. Avoid an unpinned moving branch for release builds.
5. Keep the direct lite_3d_core dependency in tenun_3d only if that package imports its public API directly; otherwise rely on tenun_3d_core to reduce unnecessary direct coupling.

## Required validation

For every engine or integration change, record exact repository SHAs and SDK versions, then run:

1. dependency resolution from the documented clean sibling checkout;
2. formatting and static analysis for lite_3d_core, tenun_3d_core, and tenun_3d;
3. package unit/widget tests, including engine primitive and chart compiler integration tests;
4. Android, iOS, Web, and macOS smoke checks according to the platform support matrix.

Keep dependency/workspace failures distinct from analyzer, test, and platform failures. Do not report a check as passing unless it has actually run and its result is recorded.

## Follow-up audit

The source repository is now known. The next code-bearing milestone is an engine API and quality audit of lite_3d_core, followed by targeted fixes and integration tests. Prioritize correctness, deterministic scene construction, geometry/cache behavior, API completeness, and clear separation between implemented and placeholder backends. Do not expand the engine feature surface until these foundations are verified.
