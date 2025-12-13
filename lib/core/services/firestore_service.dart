import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class FirestoreService {
  FirebaseFirestore? _firestore;

  FirestoreService() {
    try {
      if (Firebase.apps.isNotEmpty) {
        _firestore = FirebaseFirestore.instance;
      }
    } catch (e) {
      print("Firestore not available: $e");
    }
  }

  Future<void> addDocument(String collectionPath, Map<String, dynamic> data) async {
    if (_firestore == null) return;
    await _firestore!.collection(collectionPath).add(data);
  }

  Future<void> setDocument(String collectionPath, String documentId, Map<String, dynamic> data) async {
    if (_firestore == null) return;
    await _firestore!.collection(collectionPath).doc(documentId).set(data, SetOptions(merge: true));
  }

  Future<void> deleteDocument(String collectionPath, String documentId) async {
    if (_firestore == null) return;
    await _firestore!.collection(collectionPath).doc(documentId).delete();
  }

  Stream<List<Map<String, dynamic>>> getCollectionStream(String collectionPath) {
    if (_firestore == null) return const Stream.empty();
    return _firestore!.collection(collectionPath).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => doc.data()).toList();
    });
  }
}
