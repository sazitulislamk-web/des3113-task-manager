import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task.dart';

class TaskService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Reference to the tasks collection
  CollectionReference get _tasksRef => _db.collection('tasks');

  // Get current user ID
  String get _uid => _auth.currentUser!.uid;

  // READ: Stream of tasks for current user
  Stream<List<Task>> getTasks() {
    return _tasksRef
        .where('userId', isEqualTo: _uid)
        .snapshots()
        .map((snapshot) {
          final tasks = snapshot.docs
              .map((doc) => Task.fromFirestore(doc))
              .toList();
          tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return tasks;
        });
  }

  // CREATE: Add a new task
  Future<void> addTask(String title, String description) async {
    final task = Task(
      id: '',
      title: title.trim(),
      description: description.trim(),
      createdAt: DateTime.now(),
      userId: _uid,
    );
    await _tasksRef.add(task.toMap());
  }

  // UPDATE: Edit an existing task
  Future<void> updateTask(String taskId, String title, String description) async {
    await _tasksRef.doc(taskId).update({
      'title': title.trim(),
      'description': description.trim(),
    });
  }

  // DELETE: Remove a task
  Future<void> deleteTask(String taskId) async {
    await _tasksRef.doc(taskId).delete();
  }
}
