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
void main(){

  var employee1 = Employee("Sohib", 3000);
  print(employee1.calcualteSalary());
  var manager = Manager("Laziz", 5000, 1000);
  print(manager.calcualteSalary());
  
}