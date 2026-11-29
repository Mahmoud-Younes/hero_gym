import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/features/showcase/data/showcase_pages.dart';

/// يتحكم في صفحات العرض بدون الاعتماد على التوجيه أو DI.
class ShowcaseCubit extends Cubit<int> {
  ShowcaseCubit() : super(0);

  bool get isLast => state == kShowcasePages.length - 1;

  void next() {
    if (!isLast) emit(state + 1);
  }

  void previous() {
    if (state > 0) emit(state - 1);
  }

  void goTo(int index) {
    if (index >= 0 && index < kShowcasePages.length) emit(index);
  }
}
