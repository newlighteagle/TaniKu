import '../../domain/entities/tip.dart';

sealed class TipsState {}

class TipsLoading extends TipsState {}

class TipsLoaded extends TipsState {
  TipsLoaded(this.tips);

  final List<Tip> tips;
}

class TipsError extends TipsState {
  TipsError(this.message);

  final String message;
}
