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
void main(){
  print(action(TrafficLight.red));
  print(action(TrafficLight.yellow));
  print(action(TrafficLight.green));
}