enum TrafficLight{
  red, yellow, green;
  int durationInSeconds(){
    switch(this){
      case red: return 30;
      case yellow: return 5;
      case green: return 45;
    }
  }
}
void main(){

  var t1 = TrafficLight.red;
  print(t1.durationInSeconds());
  var t2 = TrafficLight.yellow;
  print(t2.durationInSeconds());
  var t3 = TrafficLight.green;
  print(t3.durationInSeconds());
  
}