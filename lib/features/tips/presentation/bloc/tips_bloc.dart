import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_tips.dart';
import 'tips_event.dart';
import 'tips_state.dart';

class TipsBloc extends Bloc<TipsEvent, TipsState> {
  TipsBloc(this.getTips) : super(TipsLoading()) {
    on<TipsRequested>((event, emit) async {
      emit(TipsLoading());
      try {
        emit(TipsLoaded(await getTips()));
      } catch (e) {
        emit(TipsError(e.toString().replaceFirst('Exception: ', '')));
      }
    });
  }

  final GetTips getTips;
}
