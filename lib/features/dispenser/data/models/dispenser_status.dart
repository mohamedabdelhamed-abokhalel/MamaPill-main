import 'package:cloud_firestore/cloud_firestore.dart';

class DispenserStatus {
  final String id;
  final bool isDispensing;
  final String medicineId;
  final DateTime lastDispensed;
  final int pillsRemaining;
  final bool isError;
  final String? errorMessage;

  DispenserStatus({
    required this.id,
    required this.isDispensing,
    required this.medicineId,
    required this.lastDispensed,
    required this.pillsRemaining,
    this.isError = false,
    this.errorMessage,
  });

  factory DispenserStatus.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DispenserStatus(
      id: doc.id,
      isDispensing: data['isDispensing'] ?? false,
      medicineId: data['medicineId'] ?? '',
      lastDispensed: (data['lastDispensed'] as Timestamp).toDate(),
      pillsRemaining: data['pillsRemaining'] ?? 0,
      isError: data['isError'] ?? false,
      errorMessage: data['errorMessage'],
    );
  }
}
