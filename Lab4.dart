class Book {
  String title;
  String author;
  int numberOfPage;

  Book(this.title, this.author, this.numberOfPage);


}

class Student{
  String name;
  int age;
  List<double> grade;
  
  Student(this.name, this.age, this.grade);

  double calculateAverageGrade(){
    double sum = 0.0;
    for(int i=0; i<this.grade.length; i++){
      sum+= this.grade[i];
    }
    return sum/this.grade.length;
  }
}

class BankAccount{
  int accountNumber;
  String accountHolderName;
  double balance;
  BankAccount(this.accountNumber, this.accountHolderName, this.balance);

  void deposit(double amount){
    this.balance += amount;
    print('Success!');
  }

  void withdraw(double amount){
    if(this.balance < amount){
      print('Not enough money!');
    }
    else{
    this.balance -= amount;
    print('Success!');
    }
  }

}

class Rectangle{
  double width;
  double height;

  Rectangle(this.height, this.width);

  double area()=> this.height*this.width;
  double perimeter()=> 2*(this.height+this.width);
}

enum OrderStatus{
  pendig, 
  processing,
  shipped,
  delivered,
  cancelled
}

enum TrafficLight{
  red, yellow, green
}

String action(TrafficLight s){
  switch(s){
    case TrafficLight.red:
    return "STOP!";
    case TrafficLight.yellow:
    return "Caution";
    case TrafficLight.green:
    return "GO!";
  }
}

enum UserRole{
  admin, editor, guest
}

class User{
  String name;
  UserRole role;
  User(this.name, this.role);

  bool hasEditPermission(){
    if(this.role == UserRole.admin || this.role == UserRole.editor){
      return true;
    }
    else{return false;}
  }
}

enum TrafficLight2{
  red, yellow, green;
  int durationInSeconds(){
    switch(this){
      case red: return 30;
      case yellow: return 5;
      case green: return 45;
    }
  }
}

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


class Shape{
  String color;
  Shape(this.color);
}

class Circle extends Shape{
  double radius;
  Circle(this.radius, String color): super(color);
}

class Square extends Shape{
  double sideLength;
  Square(this.sideLength, String color): super(color);
}

class Employee{
  String name;
  double baseSalary;
  Employee(this.name, this.baseSalary);

  double calcualteSalary() => baseSalary;
}

class Manager extends Employee{
  double bonus;
  Manager(String name, double baseSalary, this.bonus): super(name, baseSalary);

  @override
  double calcualteSalary() => baseSalary+bonus;
}

class LibraryItem{
  String title;
  int id;
  LibraryItem(this.title, this.id);

  String getDetails(){
    return "${this.title} with id ${this.id}";
  }
}

class Book1 extends LibraryItem{
  String author;
  Book1(int id, String title, this.author): super(title, id);

  @override
  String getDetails(){
    return "${this.title} is very interesting book that was written by ${this.author} with id ${this.id}";
  }
}
class DVD extends LibraryItem{
  String director;
  DVD(int id, String title, this.director): super(title, id);

  @override
  String getDetails(){
    return "${this.title} is very interesting film by director ${this.director} with id ${this.id}";
  }
}

mixin Flyer{
  void fly(){
    print("”Taking off!");
  }
}

class Bird with Flyer{}
class Plane with Flyer{}

mixin Logger{
  void log(String message) {
    print('[LOG] $message');
  }
}

class DataService with Logger{
  void fetchData() {
    log("Fetching Data");
    print("Data Fetched");
  }
}

mixin Validator{
  bool isEmailValid(String email){
    if(email.contains('@') && email.contains('.')){return true;}
    else{return false;}
  }
  bool isPasswordStrong(String password){
    if(password.length>=8){return true;}
    else{return false;}
  }
}

class UserSignup with Validator{
  String password;
  String Email;
  UserSignup(this.Email, this.password);

  void IsValid(){
    if(isEmailValid(this.Email)){print("Email is Correct");}
    else{print("Email is incorrect");}
    if(isPasswordStrong(this.password)){print("Password is Correct");}
    else{print("Password is incorrect");}
  }
}

mixin Performer{
  void perform(){print("Performing on stage!");}
}

mixin Musician{
  void playInstrument(){print("Playing an instrument!");}
}

class Artist{
  String name;
  Artist(this.name);
}

class Dancer extends Artist with Performer{
  String style;
  Dancer(String name, this.style):super(name);
}

class Guitarist extends Artist with Musician, Performer{
  String instrument;
  Guitarist(String name, this.instrument):super(name);
}

void main(){
  var Cloud_computing = Book("Book-computing-concepts-technology-amp-architecture-by-thomas-erl-feismo", "thomas-erl-feismo", 558);
  print("${Cloud_computing.title} \n ${Cloud_computing.author} \n ${Cloud_computing.numberOfPage}");

  var S1 = Student("Anvar", 18, [5.5, 8.5, 10.0, 7.0, 6.0]);
  print(S1.calculateAverageGrade());

  var BankA = BankAccount(123456, "Xondamir", 5000.0);
  print("${BankA.accountNumber} ${BankA.accountHolderName} ${BankA.balance}");
  BankA.deposit(200.0);
  print("${BankA.accountNumber} ${BankA.accountHolderName} ${BankA.balance}");
  BankA.withdraw(300.0);
  print("${BankA.accountNumber} ${BankA.accountHolderName} ${BankA.balance}");
  BankA.withdraw(30000.0);
  print("${BankA.accountNumber} ${BankA.accountHolderName} ${BankA.balance}");

  var R1 = Rectangle(5.5, 6.5);
  print(R1.area());
  print(R1.perimeter());

  var order = OrderStatus.processing;
  print(order);

  print(action(TrafficLight.red));
  print(action(TrafficLight.yellow));
  print(action(TrafficLight.green));

  var user1 = User("Anvar", UserRole.admin);
  print("${user1.name} ${user1.hasEditPermission()}");
  var user2 = User("Abror", UserRole.editor);
  print("${user2.name} ${user2.hasEditPermission()}");
  var user3 = User("Temur", UserRole.guest);
  print("${user3.name} ${user3.hasEditPermission()}");

  var t1 = TrafficLight2.red;
  print(t1.durationInSeconds());
  var t2 = TrafficLight2.yellow;
  print(t2.durationInSeconds());
  var t3 = TrafficLight2.green;
  print(t3.durationInSeconds());


  var dog = Dog(1.0, 30.0, "black");
  dog.makeSound();
  var cat = Cat(0.5, 3.0, "White");
  cat.makeSound();

  var circle = Circle(5, 'red');
  print("${circle.radius} ${circle.color}");

  var square = Square(7, 'red');
  print("${square.sideLength} ${square.color}");

  var employee1 = Employee("Sohib", 3000);
  print(employee1.calcualteSalary());
  var manager = Manager("Laziz", 5000, 1000);
  print(manager.calcualteSalary());

  var book1 = Book1(1, "Book-computing-concepts-technology-amp-architecture-by-thomas-erl-feismo", "thomas-erl-feismo");
  print(book1.getDetails());
  var dvd = DVD(2, "DVD1234", "someone");
  print(dvd.getDetails());
  
  var bird1 = Bird();
  print("Bird:");
  bird1.fly();
  var plane = Plane();
  print("Plane:");
  plane.fly();

  var ds = DataService();
  ds.fetchData();

  var user4 = UserSignup("Somevody@mail.com", "qwertyui");
  user4.IsValid();
  var user5 = UserSignup("Somevodymail.com", "qwertyu");
  user5.IsValid();

  
  
}