import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/tip_model.dart';

class TipRemoteDataSource {
  const TipRemoteDataSource(this.firestore);

  final FirebaseFirestore firestore;

  Future<List<TipModel>> getTips() async {
    final snapshot = await firestore.collection('tips').orderBy('order').get();
    return snapshot.docs
        .map((doc) => TipModel.fromMap(doc.id, doc.data()))
        .toList();
  }
}
