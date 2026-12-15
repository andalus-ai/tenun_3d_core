# Agent guidance

## 3D chart animation lifecycle
- Keep chart animation optional; static rendering must not require a ticker, timer, controller, or visibility observer.
- Use `Chart3DVisibilityBinding` to combine host visibility, Flutter `TickerMode`, and the chart's animation policy before starting 3D model animation or auto-rotation.
- A null host visibility or ticker-mode listenable means that gate is open. The caller owns and disposes all supplied listenables.
- The binding only reports whether animation is active. Renderer widgets own their viewer/controller and must pause/resume it using the controller's state-preserving APIs.
- Rebind listenables when widget dependencies change and dispose the binding with the owning State. Never dispose host-owned listenables.
- Reduced-motion policy must override visibility and TickerMode; do not start model animation or auto-rotation when animation is disabled.
- Add tests for independent gates, reduced motion, notifier replacement, and listener cleanup.
