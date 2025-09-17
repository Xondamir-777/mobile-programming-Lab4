class Animal{
  double size;
  double weight;
  Animal(this.size, this.weight);
  void makeSound(){
    print("");
  }
}

class Dog extends Animal{
  String color;
  Dog(double size, double weight, this.color): super(size, weight);

  @override
  void makeSound(){
    print("Woof");
  }
}

class Cat extends Animal{
  String color;
  Cat(double size, double weight, this.color): super(size, weight);

  @override
  void makeSound(){
    print("Meow");
  }
}
void main(){


  var dog = Dog(1.0, 30.0, "black");
  dog.makeSound();
  var cat = Cat(0.5, 3.0, "White");
  cat.makeSound();

  
}