mixin Flyer{
  void fly(){
    print("”Taking off!");
  }
}

class Bird with Flyer{}
class Plane with Flyer{}
void main(){

  var bird1 = Bird();
  print("Bird:");
  bird1.fly();
  var plane = Plane();
  print("Plane:");
  plane.fly();
  
}