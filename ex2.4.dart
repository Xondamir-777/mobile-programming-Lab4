enum UserRole{
  admin, editor, guest
}

class User{
  String name;
  UserRole role;
  User(this.name, this.role);

  bool hasEditPermission(){
    if(this.role == UserRole.admin || this.role == UserRole.editor){
      return true;
    }
    else{return false;}
  }
}

void main(){

  var user1 = User("Anvar", UserRole.admin);
  print("${user1.name} ${user1.hasEditPermission()}");
  var user2 = User("Abror", UserRole.editor);
  print("${user2.name} ${user2.hasEditPermission()}");
  var user3 = User("Temur", UserRole.guest);
  print("${user3.name} ${user3.hasEditPermission()}");
}