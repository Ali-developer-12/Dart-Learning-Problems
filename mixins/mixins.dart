// Mixins in Dart
// A mixin lets a class reuse code in another class without inheritance.
// Think of a mixin as a small bundle of behaviour you can add with "with".

// A mixin for anything that can fly.
mixin Flyer {
  // Every Flyer can fly.
  void fly() {
    print('I can fly!');
  }
}

// A mixin for anything that can swim.
mixin Swimmer {
  // Every Swimmer can swim.
  void swim() {
    print('I can swim!');
  }
}

// A Bird only flies, so it uses the Flyer mixin.
class Bird with Flyer {
  String name;

  Bird(this.name);

  void showName() {
    print('Bird name: $name');
  }
}

// A Duck can do both, so it uses two mixins with "with".
class Duck with Flyer, Swimmer {
  String name;

  Duck(this.name);

  void showName() {
    print('Duck name: $name');
  }
}

void main() {
  // Create a Bird and let it fly.
  Bird bird = Bird('Parrot');
  bird.showName();
  bird.fly();

  // Create a Duck and let it fly and swim.
  Duck duck = Duck('Donald');
  duck.showName();
  duck.fly();
  duck.swim();
}
