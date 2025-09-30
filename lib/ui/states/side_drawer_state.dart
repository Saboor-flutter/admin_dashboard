import 'package:flutter_riverpod/flutter_riverpod.dart';

// Side drawer state model
class SideDrawerState {
  final bool isOpen;
  final bool isExpanded;
  final String selectedRoute;

  const SideDrawerState({
    this.isOpen = true,
    this.isExpanded = true,
    this.selectedRoute = '/dashboard',
  });

  SideDrawerState copyWith({
    bool? isOpen,
    bool? isExpanded,
    String? selectedRoute,
  }) {
    return SideDrawerState(
      isOpen: isOpen ?? this.isOpen,
      isExpanded: isExpanded ?? this.isExpanded,
      selectedRoute: selectedRoute ?? this.selectedRoute,
    );
  }
}

// Side drawer notifier
class SideDrawerNotifier extends StateNotifier<SideDrawerState> {
  SideDrawerNotifier() : super(const SideDrawerState());

  void toggleDrawer() {
    state = state.copyWith(isOpen: !state.isOpen);
  }

  void toggleExpanded() {
    state = state.copyWith(isExpanded: !state.isExpanded);
  }

  void setSelectedRoute(String route) {
    state = state.copyWith(selectedRoute: route);
  }

  void openDrawer() {
    state = state.copyWith(isOpen: true);
  }

  void closeDrawer() {
    state = state.copyWith(isOpen: false);
  }
}

// Provider for side drawer state
final sideDrawerProvider = StateNotifierProvider<SideDrawerNotifier, SideDrawerState>(
  (ref) => SideDrawerNotifier(),
);

