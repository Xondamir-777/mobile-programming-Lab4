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

void main(){
  var S1 = Student("Anvar", 18, [5.5, 8.5, 10.0, 7.0, 6.0]);
  print(S1.calculateAverageGrade());

}