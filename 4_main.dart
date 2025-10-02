import '2_list_queue.dart';
import '3_linked_list_queue.dart';

void main() {
  final listQueue = ListQueue();
  print('ListQueue initially: ' + listQueue.toString());
  listQueue.enqueue(10);
  listQueue.enqueue(20);
  listQueue.enqueue(30);
  print('ListQueue after enqueues: ' + listQueue.toString());
  print('ListQueue dequeue: ' + (listQueue.dequeue()?.toString() ?? 'null'));
  print('ListQueue after one dequeue: ' + listQueue.toString());
  print('ListQueue isEmpty: ' + listQueue.isEmpty.toString());

  print('');

  final llQueue = LinkedListQueue();
  print('LinkedListQueue initially: ' + llQueue.toString());
  llQueue.enqueue(5);
  llQueue.enqueue(15);
  llQueue.enqueue(25);
  print('LinkedListQueue after enqueues: ' + llQueue.toString());
  print('LinkedListQueue dequeue: ' + (llQueue.dequeue()?.toString() ?? 'null'));
  print('LinkedListQueue after one dequeue: ' + llQueue.toString());
  print('LinkedListQueue isEmpty: ' + llQueue.isEmpty.toString());
}


