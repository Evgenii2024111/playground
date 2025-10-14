import '../lib/bunny.dart';

class Stack<T> {
  final List<T> _items = [];

  void push(T item) => _items.add(item);

  T pop() {
    if (_items.isEmpty) {
      throw StateError('Cannot pop from an empty stack');
    }
    return _items.removeLast();
  }

  T peek() {
    if (_items.isEmpty) {
      throw StateError('Cannot peek an empty stack');
    }
    return _items.last;
  }

  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;
  int get length => _items.length;
}

void printBunniesRecursive(Bunny bunny) {
  print(bunny.name);

  for (final baby in bunny.babies) {
    printBunniesRecursive(baby);
  }
}

void printBunniesWithStack(Bunny root) {
  final stack = Stack<Bunny>();
  stack.push(root);

  while (stack.isNotEmpty) {
    final current = stack.pop();
    print(current.name);

    for (int i = current.babies.length - 1; i >= 0; i--) {
      stack.push(current.babies[i]);
    }
  }
}

void main() {
  final bunnyFamily = Bunny(
    name: 'mommy',
    babies: [
      Bunny(
        name: 'Happy',
        babies: [
          Bunny(name: 'Larry', babies: []),
          Bunny(name: 'Barry', babies: []),
        ],
      ),
      Bunny(
        name: 'Tappy',
        babies: [
          Bunny(name: 'Walt', babies: []),
          Bunny(name: 'Salt', babies: []),
          Bunny(name: 'Malt', babies: []),
        ],
      ),
      Bunny(
        name: 'Mappy',
        babies: [Bunny(name: 'Bob', babies: [])],
      ),
    ],
  );

  print(' Using Recursion: ');
  printBunniesRecursive(bunnyFamily);

  print('\n Using Stack: ');
  printBunniesWithStack(bunnyFamily);
}
