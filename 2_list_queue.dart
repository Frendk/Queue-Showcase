class ListQueue {
  final List<int> _data = <int>[];

  void enqueue(int value) {
    _data.add(value);
  }

  int? dequeue() {
    if (isEmpty) {
      return null;
    }
    return _data.removeAt(0);
  }

  bool get isEmpty => _data.isEmpty;

  @override
  String toString() {
    if (isEmpty) {
      return 'Empty';
    }
    return _data.join(' -> ');
  }
}


