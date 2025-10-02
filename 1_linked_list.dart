class Node {
  Node(this.value, [this.next]);

  int value;
  Node? next;
  Node? previous;

  @override
  String toString() {
    final result = StringBuffer();
    result.write(value);
    var nextNode = next;
    while (nextNode != null) {
      result.write(" -> ");
      result.write(nextNode.value);
      nextNode = nextNode.next;
    }
    return result.toString();
  }
}

class LinkedList {
  Node? head;
  Node? tail;

  void addLast(int value) {
    final newNode = Node(value);
    if (head == null) {
      head = newNode;
      tail = newNode;
    } else {
      tail?.next = newNode;
      tail = newNode;
    }
  }

  void addFirst(int value) {
    final newNode = Node(value);
    if (head == null) {
      head = newNode;
      tail = newNode;
    } else {
      newNode.next = head;
      head = newNode;
    }
  }

  int removeFirst() {
    if (head == null) {
      throw StateError('Cannot remove from an empty list');
    }

    final int removedValue = head!.value;
    if (head == tail) {
      head = null;
      tail = null;
    } else {
      head = head!.next;
    }
    return removedValue;
  }

  void removeLast() {
    if (head == null) {
      return;
    }

    if (isEmpty) {
      throw Exception("There is nothing you can remove");
    } else if (head == tail) {
      head = null;
      tail = null;
    } else {
      var current = head;
      while (current!.next != tail) {
        current = current.next;
      }
      current.next = null;
      tail = current;
    }
  }

  bool get isEmpty => head == null;

  @override
  String toString() {
    if (isEmpty) {
      return 'Empty';
    }
    if (head == null) {
      return 'Empty';
    }
    return head.toString();
  }
}

void main() {
  final myList = LinkedList();
  myList.addFirst(61);
  myList.removeLast();
  myList.addLast(42);
  myList.addFirst(50);
  myList.addLast(10);
  myList.addFirst(55);
  myList.addLast(3);
  myList.removeFirst();
  myList.removeLast();

  print(myList.isEmpty); 
  print(myList);
}