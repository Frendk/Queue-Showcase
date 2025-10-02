import '1_linked_list.dart';

class LinkedListQueue {
  LinkedList _data = LinkedList();

  // Constant time operation: O(1)
  bool get isEmpty => _data.isEmpty;

  // Constant time operation: O(1)
  void enqueue(int value) {
    // _data.add(value);
    _data.addLast(value);
  }

  // Linear time operation: O(n)
  int? dequeue() {
    if (_data.isEmpty) {
      return null;
    }
    return _data.removeFirst();
  }

  @override
  String toString() {
    return _data.toString();
  }
}