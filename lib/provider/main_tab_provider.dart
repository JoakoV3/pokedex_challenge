import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_tab_provider.g.dart';

@riverpod
class MainSelectedTab extends _$MainSelectedTab {
  @override
  int build() => 0;

  void selectIndex(int index) => state = index;
}
