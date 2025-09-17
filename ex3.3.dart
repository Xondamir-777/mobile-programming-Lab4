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

void main(){

  var circle = Circle(5, 'red');
  print("${circle.radius} ${circle.color}");

  var square = Square(7, 'red');
  print("${square.sideLength} ${square.color}");
  
}