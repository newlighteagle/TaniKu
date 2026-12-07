import '../entities/tip.dart';

abstract class TipRepository {
  Future<List<Tip>> getTips();
}
