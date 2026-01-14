import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_manager/models/task.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String uid;

  FirestoreService({required this.uid});

  CollectionReference get _taskCollection => _db.collection('users').doc(uid).collection('tasks');

  Stream<List<Task>> getTasks() {
    return _taskCollection.snapshots().map(
          (snapshot) => snapshot.docs.map((doc) => Task.fromDocument(doc)).toList(),
    );
  }

  Future<void> addTask(String name, String description) async {
    await _taskCollection.add({'name': name, 'description': description, 'isChecked': false});
  }

  Future<void> updateTask(Task task) async {
    await _taskCollection.doc(task.id).update(task.toMap());
  }

  Future<void> deleteTask(String taskId) async {
    await _taskCollection.doc(taskId).delete();
  }

  Future<void> toggleChecked(Task task) async {
    await _taskCollection.doc(task.id).update({'isChecked': !task.isChecked});
  }
}