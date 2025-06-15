import 'package:flutter/material.dart';
import '../../data/models/dispenser_status.dart';


class DispenserStatusWidget extends StatelessWidget {
  final DispenserStatus status;

  const DispenserStatusWidget({
    Key? key,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Dispenser Status',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Icon(
                  status.isError ? Icons.error : Icons.check_circle,
                  color: status.isError ? Colors.red : Colors.green,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoRow('Status', status.isDispensing ? 'Dispensing' : 'Ready'),
            _buildInfoRow('Pills Remaining', '${status.pillsRemaining}'),
            _buildInfoRow(
              'Last Dispensed',
              status.lastDispensed.toString(),
            ),
            if (status.isError && status.errorMessage != null)
              _buildErrorMessage(status.errorMessage!),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(value),
        ],
      ),
    );
  }

  Widget _buildErrorMessage(String message) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.red.shade100,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            const Icon(Icons.warning, color: Colors.red),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
