mixin Logger{
  void log(String message) {
    print('[LOG] $message');
  }
}

class DataService with Logger{
  void fetchData() {
    log("Fetching Data");
    print("Data Fetched");
  }
}
void main(){

  var ds = DataService();
  ds.fetchData();

  
}