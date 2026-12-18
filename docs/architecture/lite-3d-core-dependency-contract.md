# `lite_3d_core` dependency contract

## Status

**Blocked pending source ownership and availability.** This document records the dependency boundary that must be resolved before a clean checkout of the Tenun 3D workspace can be considered reproducible.

The package manifest currently declares `lite_3d_core` as a local path dependency:

```yaml
lite_3d_core:
  path: ../lite_3d_core
```

The lockfile also records it as a path dependency at version `0.1.0`. The package is therefore expected to exist as a sibling directory when resolving `tenun_3d_core`.

## Evidence and scope

- `lib/compiler/chart_compiler.dart` imports `package:lite_3d_core/lite_3d_core.dart`.
- The compiler uses engine-level scene, entity, geometry, material, and vector primitives supplied by that package.
- The source repository for this package has not yet been identified in the accessible `andalus-ai` repositories.
- This is not proof that the package does not exist elsewhere. It may be private, local, unpublished, or hosted under a different repository name.

Do not infer package ownership or recreate the engine from its call sites.

## Required resolution

Before changing the dependency, establish all of the following:

1. **Canonical source** — identify the authoritative repository or workspace package containing the implementation.
2. **Ownership** — decide whether `lite_3d_core` remains a separate foundational package or is intentionally consolidated into another package.
3. **API contract** — inventory every imported public symbol and confirm its owning package. Keep scene/ECS/geometry primitives in one authoritative layer; do not create duplicate types across `tenun_3d_core` and the engine package.
4. **Versioning** — choose a reproducible dependency strategy: a hosted version, a pinned Git dependency, or a documented monorepo path. Avoid an unpinned moving branch for release builds.
5. **Workspace setup** — document the exact checkout layout and bootstrap commands for contributors and CI.

## Prohibited shortcuts

- Do not delete the path dependency merely to make `pub get` proceed.
- Do not substitute an unrelated package with a similar name.
- Do not copy partial engine classes into `tenun_3d_core` without an explicit ownership/consolidation decision and migration plan.
- Do not claim a clean checkout, analyzer, test, or platform build is verified until it has actually run with the canonical dependency present.

## CI and release gate

Once the canonical source is available, add a workspace preflight that fails with an actionable message when the dependency is missing, then run:

1. dependency resolution from a clean checkout;
2. formatting and static analysis for `lite_3d_core`, `tenun_3d_core`, and `tenun_3d`;
3. package unit/widget tests;
4. the documented Android, iOS, Web, and macOS smoke matrix (with Windows explicitly unsupported unless upstream support changes).

Record exact commit SHAs, SDK versions, platform, command, and result. Keep missing-source/preflight failures distinct from code/test failures.

## Next action

Provide the canonical `lite_3d_core` source location or confirm that it must be established as a new package. After that decision, implement the dependency resolution and CI gate as a separate code-bearing milestone.
