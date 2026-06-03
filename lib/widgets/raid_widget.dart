import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:project_aether/services/raid_service.dart';

class RaidWidget extends StatelessWidget {
  const RaidWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirebaseFirestore.instance;

    final raidService = RaidService(firestore: firestore);

    final eventRef = firestore.collection('events').doc('dragon_raid');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Dragon Raid',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            StreamBuilder<DocumentSnapshot>(
              stream: eventRef.snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text('Error loading raid data');
                }
                if (!snapshot.hasData || !snapshot.data!.exists) {
                  return Text('Loading raid data...');
                }
                final data = snapshot.data!.data() as Map<String, dynamic>;
                final slotsFilled = data['slots_filled'] as int;
                final maxSlots = data['max_slots'] as int;
                return Text('Slots Filled: $slotsFilled / $maxSlots');
              },
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final success = await raidService.joinRaid(userId: DateTime.now().millisecondsSinceEpoch.toString());
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(success ? 'Joined the raid!' : 'Failed to join the raid.'),
                  ),
                );
              },
              child: Text('Join Raid'),
            ),
          ],
        ),
      ),
    );
  }
}