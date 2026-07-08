class Person {}

class Player extends Person {}

class Student with Playable {
  @override
  void play() {
    // TODO: implement play
    super.play();
  }
}

mixin Playable {
  void play() {
    // play
  }
}

mixin Logger {
  log() {}
}
