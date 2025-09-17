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

  
}