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
void main(){

  var book1 = Book1(1, "Book-computing-concepts-technology-amp-architecture-by-thomas-erl-feismo", "thomas-erl-feismo");
  print(book1.getDetails());
  var dvd = DVD(2, "DVD1234", "someone");
  print(dvd.getDetails());
  
}