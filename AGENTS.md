# Agent guidance

## 3D chart animation lifecycle
- Keep chart animation optional; static rendering must not require a ticker, timer, controller, or visibility observer.
- Use Chart3DVisibilityBinding to combine host visibility, Flutter TickerMode, and the chart animation policy before starting 3D model animation or auto-rotation.
- A null host visibility or ticker-mode listenable means that gate is open. The caller owns and disposes all supplied listenables.
- The binding only reports whether animation is active. Renderer widgets own their viewer/controller and must pause/resume it using the controller state-preserving APIs.
- Rebind listenables when widget dependencies change and dispose the binding with the owning State. Never dispose host-owned listenables.
- Reduced-motion policy must override visibility and TickerMode; do not start model animation or auto-rotation when animation is disabled.
- Add tests for independent gates, reduced motion, notifier replacement, and listener cleanup.

## Foundational 3D dependency ownership
- Treat andalus-ai/lite_3d_core as the canonical standalone engine package and ../lite_3d_core as the current workspace dependency path.
- lite_3d_core owns generic scene/ECS/geometry/material/camera/light/animation primitives; tenun_3d_core owns chart-specific compilation, layout, chart interaction, and lifecycle integration.
- Do not duplicate or partially reimplement engine types in tenun_3d_core.
- Keep the sibling path dependency until an explicit release/versioning milestone establishes a reproducible hosted or pinned Git dependency strategy.
- Follow docs/architecture/lite-3d-core-dependency-contract.md for ownership, workspace, versioning, and CI gates.
- Treat the engine source as available, but do not assume every advertised backend or advanced feature is implemented or production-ready.
- Distinguish a missing sibling checkout from a code failure. Never report dependency resolution, tests, analysis, or platform builds as passing without recorded execution evidence.
