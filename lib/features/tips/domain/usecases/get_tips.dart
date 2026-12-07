import '../entities/tip.dart';
import '../repositories/tip_repository.dart';

class GetTips {
  const GetTips(this.repository);

  final TipRepository repository;

  Future<List<Tip>> call() => repository.getTips();
}
