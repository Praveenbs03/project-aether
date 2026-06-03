import 'package:cloud_firestore/cloud_firestore.dart';

class RaidService {
  RaidService ({required FirebaseFirestore firestore}) : _firestore = firestore;

  final FirebaseFirestore _firestore;

  Future<bool> joinRaid({
    required String userId,
  }) async {
    final eventRef = _firestore.collection('events').doc('dragon_raid');
    try{
      return await _firestore.runTransaction<bool>(
        (transaction)async {
          final snapshot = await transaction.get(eventRef);
          final data = snapshot.data();

          if (data == null){
            return false;
          }
          final int slotsFilled = data['slots_filled'] as int;

          final int maxSlots = data['max_slots'] as int;

          if(slotsFilled >= maxSlots){
            return false;
          }
          transaction.update(eventRef,{
            'slots_filled': slotsFilled + 1,
          });
          return true;
        },
      );
    } catch(_){
      return false;
    }
  }
  
}