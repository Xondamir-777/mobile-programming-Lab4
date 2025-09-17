class BankAccount{
  int accountNumber;
  String accountHolderName;
  double balance;
  BankAccount(this.accountNumber, this.accountHolderName, this.balance);

  void deposit(double amount){
    this.balance += amount;
    print('Success!');
  }

  void withdraw(double amount){
    if(this.balance < amount){
      print('Not enough money!');
    }
    else{
    this.balance -= amount;
    print('Success!');
    }
  }

}

void main(){

  var BankA = BankAccount(123456, "Xondamir", 5000.0);
  print("${BankA.accountNumber} ${BankA.accountHolderName} ${BankA.balance}");
  BankA.deposit(200.0);
  print("${BankA.accountNumber} ${BankA.accountHolderName} ${BankA.balance}");
  BankA.withdraw(300.0);
  print("${BankA.accountNumber} ${BankA.accountHolderName} ${BankA.balance}");
  BankA.withdraw(30000.0);
  print("${BankA.accountNumber} ${BankA.accountHolderName} ${BankA.balance}");
  
}