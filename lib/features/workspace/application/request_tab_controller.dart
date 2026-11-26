import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestTab {
  const RequestTab({required this.id, required this.title});

  final String id;
  final String title;
}

class RequestTabState {
  const RequestTabState({required this.tabs, required this.activeIndex});

  factory RequestTabState.initial() =>
      const RequestTabState(tabs: [RequestTab(id: 'scratch', title: 'Scratch')], activeIndex: 0);

  final List<RequestTab> tabs;
  final int activeIndex;

  RequestTabState copyWith({List<RequestTab>? tabs, int? activeIndex}) {
    return RequestTabState(
      tabs: tabs ?? this.tabs,
      activeIndex: activeIndex ?? this.activeIndex,
    );
  }
}

final requestTabControllerProvider = NotifierProvider<RequestTabController, RequestTabState>(
  RequestTabController.new,
);

class RequestTabController extends Notifier<RequestTabState> {
  @override
  RequestTabState build() => RequestTabState.initial();

  void addTab({required String id, required String title}) {
    final nextTabs = [...state.tabs, RequestTab(id: id, title: title)];
    state = state.copyWith(tabs: nextTabs, activeIndex: nextTabs.length - 1);
  }

  void closeTab(int index) {
    if (state.tabs.length == 1) return;
    final nextTabs = [...state.tabs]..removeAt(index);
    final nextIndex = state.activeIndex >= nextTabs.length ? nextTabs.length - 1 : state.activeIndex;
    state = state.copyWith(tabs: nextTabs, activeIndex: nextIndex);
  }

  void activate(int index) {
    if (index < 0 || index >= state.tabs.length) return;
    state = state.copyWith(activeIndex: index);
  }
}
