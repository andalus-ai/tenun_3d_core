import 'package:lite_3d_core/lite_3d_core.dart';

/// Selection state management.
class SelectionManager {
  SelectionManager({this.multiSelect = false, this.toggleOnSecondClick = true});

  /// Currently selected entities.
  final Set<EntityId> _selected = {};

  /// Currently hovered entity.
  EntityId? _hovered;

  /// Whether multiple entities can be selected at once.
  final bool multiSelect;

  /// Whether clicking an already selected entity deselects it.
  final bool toggleOnSecondClick;

  /// Callback when selection changes.
  void Function(Set<EntityId>)? onSelectionChanged;

  /// Callback when hover changes.
  void Function(EntityId?)? onHoverChanged;

  /// Gets the currently selected entity IDs.
  Set<EntityId> get selected => Set.unmodifiable(_selected);

  /// Gets the currently hovered entity ID.
  EntityId? get hovered => _hovered;

  /// Selects an entity.
  void select(EntityId id, {bool additive = false}) {
    if (!multiSelect && !additive) {
      _selected.clear();
    }

    if (_selected.contains(id) && toggleOnSecondClick && !additive) {
      _selected.remove(id);
    } else {
      _selected.add(id);
    }

    onSelectionChanged?.call(_selected);
  }

  /// Deselects an entity.
  void deselect(EntityId id) {
    if (_selected.remove(id)) {
      onSelectionChanged?.call(_selected);
    }
  }

  /// Clears all selections.
  void clearSelection() {
    if (_selected.isNotEmpty) {
      _selected.clear();
      onSelectionChanged?.call(_selected);
    }
  }

  /// Sets the hovered entity.
  void setHovered(EntityId? id) {
    if (_hovered != id) {
      _hovered = id;
      onHoverChanged?.call(id);
    }
  }

  /// Clears hover state.
  void clearHover() {
    if (_hovered != null) {
      _hovered = null;
      onHoverChanged?.call(null);
    }
  }

  /// Checks if an entity is selected.
  bool isSelected(EntityId id) => _selected.contains(id);

  /// Checks if an entity is hovered.
  bool isHovered(EntityId id) => _hovered == id;
}
