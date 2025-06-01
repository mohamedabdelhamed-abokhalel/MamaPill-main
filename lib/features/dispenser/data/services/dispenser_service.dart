import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/dispenser_status.dart';

class DispenserService {
  final FirebaseFirestore _firestore;
  final String? _patientId;

  DispenserService({FirebaseFirestore? firestore, String? patientId})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _patientId = patientId;

  Stream<DispenserStatus> watchDispenserStatus(String dispenserId) {
    return _firestore
        .collection('dispenser_medicine')
        .doc(dispenserId)
        .snapshots()
        .map((doc) => DispenserStatus.fromFirestore(doc));
  }

  Stream<List<DispenserStatus>> watchAllDispensers() {
    Query<Map<String, dynamic>> query = _firestore.collection('dispenser_medicine');
    
    // If patientId is provided, filter by it
    if (_patientId != null) {
      query = query.where('patientId', isEqualTo: _patientId);
    }
    
    return query.snapshots().map((snapshot) => snapshot.docs
        .map((doc) => DispenserStatus.fromFirestore(doc))
        .toList());
  }
}
