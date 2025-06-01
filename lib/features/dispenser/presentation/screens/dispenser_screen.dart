import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/services/dispenser_service.dart';
import '../widgets/dispenser_status_widget.dart';
import '../../data/models/dispenser_status.dart';

class DispenserScreen extends StatefulWidget {
  const DispenserScreen({Key? key}) : super(key: key);

  @override
  State<DispenserScreen> createState() => _DispenserScreenState();
}

class _DispenserScreenState extends State<DispenserScreen> {
  late final DispenserService _dispenserService;

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      // Get the user's data to check if they're a patient
      FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get()
          .then((doc) {
        if (doc.exists) {
          final userData = doc.data()!;
          if (userData['role'] == 'patient') {
            setState(() {
              _dispenserService = DispenserService(patientId: userData['patientId']);
            });
          } else {
            // For doctors and staff, show all dispensers
            setState(() {
              _dispenserService = DispenserService();
            });
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pill Dispenser'),
      ),
      body: StreamBuilder<List<DispenserStatus>>(
        stream: _dispenserService.watchAllDispensers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final dispensers = snapshot.data ?? [];

          if (dispensers.isEmpty) {
            return const Center(
              child: Text('No dispensers found'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: dispensers.length,
            itemBuilder: (context, index) {
              return DispenserStatusWidget(status: dispensers[index]);
            },
          );
        },
      ),
    );
  }
}
