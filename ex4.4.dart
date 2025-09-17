mixin Validator{
  bool isEmailValid(String email){
    if(email.contains('@') && email.contains('.')){return true;}
    else{return false;}
  }
  bool isPasswordStrong(String password){
    if(password.length>=8){return true;}
    else{return false;}
  }
}

class UserSignup with Validator{
  String password;
  String Email;
  UserSignup(this.Email, this.password);

  void IsValid(){
    if(isEmailValid(this.Email)){print("Email is Correct");}
    else{print("Email is incorrect");}
    if(isPasswordStrong(this.password)){print("Password is Correct");}
    else{print("Password is incorrect");}
  }
}
void main(){

  var user4 = UserSignup("Somevody@mail.com", "qwertyui");
  user4.IsValid();
  var user5 = UserSignup("Somevodymail.com", "qwertyu");
  user5.IsValid();
  
}