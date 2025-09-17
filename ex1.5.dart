class Rectangle{
  double width;
  double height;

  Rectangle(this.height, this.width);

  double area()=> this.height*this.width;
  double perimeter()=> 2*(this.height+this.width);
}
void main(){

  var R1 = Rectangle(5.5, 6.5);
  print(R1.area());
  print(R1.perimeter());
}