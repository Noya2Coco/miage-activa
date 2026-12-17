import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import 'activity.dart';

/// Ignore une activité mal formée pour ne pas bloquer toute la liste.
Activity? tryParseActivity(String id, Map<String, dynamic> data) {
  try {
    return Activity.fromMap(id, data);
  } on FormatException catch (error) {
    debugPrint('Activité $id ignorée : ${error.message}');
    return null;
  }
}

abstract class ActivityRepository {
  Stream<List<Activity>> watchActivities();
}

class FirestoreActivityRepository implements ActivityRepository {
  FirestoreActivityRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  @override
  Stream<List<Activity>> watchActivities() {
    return _firestore.collection('activities').snapshots().map((snapshot) {
      final activities = snapshot.docs
          .map((document) => tryParseActivity(document.id, document.data()))
          .whereType<Activity>()
          .toList();
      activities.sort((first, second) => first.title.compareTo(second.title));
      return activities;
    });
  }
}
