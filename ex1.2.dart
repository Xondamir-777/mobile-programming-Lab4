class Book {
  String title;
  String author;
  int numberOfPage;

  Book(this.title, this.author, this.numberOfPage);


}

void main(){
  var Cloud_computing = Book("Book-computing-concepts-technology-amp-architecture-by-thomas-erl-feismo", "thomas-erl-feismo", 558);
  print("${Cloud_computing.title} \n ${Cloud_computing.author} \n ${Cloud_computing.numberOfPage}");

}