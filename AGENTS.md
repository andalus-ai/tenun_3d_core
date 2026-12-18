# Agent guidance

## 3D chart animation lifecycle
- Keep chart animation optional; static rendering must not require a ticker, timer, controller, or visibility observer.
- Use `Chart3DVisibilityBinding` to combine host visibility, Flutter `TickerMode`, and the chart's animation policy before starting 3D model animation or auto-rotation.
- A null host visibility or ticker-mode listenable means that gate is open. The caller owns and disposes all supplied listenables.
- The binding only reports whether animation is active. Renderer widgets own their viewer/controller and must pause/resume it using the controller's state-preserving APIs.
- Rebind listenables when widget dependencies change and dispose the binding with the owning State. Never dispose host-owned listenables.
- Reduced-motion policy must override visibility and TickerMode; do not start model animation or auto-rotation when animation is disabled.
- Add tests for independent gates, reduced motion, notifier replacement, and listener cleanup.

## Foundational 3D dependency ownership
- Treat `lite_3d_core` as a required foundational dependency while the current manifest points to `../lite_3d_core`; do not remove or replace it to work around a missing checkout.
- Before changing its source, dependency form, or public API, identify the canonical implementation and establish package ownership.
- Keep scene/ECS/geometry/material primitives in one authoritative package. Do not duplicate or partially reimplement engine types in `tenun_3d_core`.
- Follow `docs/architecture/lite-3d-core-dependency-contract.md` for source discovery, API inventory, versioning, workspace setup, and CI/release gates.
- Distinguish a missing sibling checkout from a code failure. Never report dependency resolution, tests, analysis, or platform builds as passing without recorded execution evidence.
