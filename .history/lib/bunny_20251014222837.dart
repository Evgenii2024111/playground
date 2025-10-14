class Bunny {
  final String name;
  final List<Bunny> babies;

  Bunny({required this.name, required this.babies});
}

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
