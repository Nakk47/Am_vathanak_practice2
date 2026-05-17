class BankAccount {
  final int accountId;
  final String accountOwner;
  double _balance = 0;

  BankAccount(this.accountId, this.accountOwner);

  double balance() {
    return _balance;
  }

  void withdraw(double amount) {
    if (_balance >= amount) {
      _balance -= amount;
      print("successful");
    } else {
      print("Not enough money");
    }
  }
  void credit(double amount) {
    _balance+=amount;
    print("Money added");
  }
}
class Bank {
  List<BankAccount>accounts=[];
  BankAccount? createAccount(int accountId, String accountOwner) {
    for (var acc in accounts) {
      if (acc.accountId==accountId){
        print("Account ID already exists");
        return null;
    }
    }
    BankAccount newAccount = BankAccount(accountId, accountOwner);
    accounts.add(newAccount);
    return newAccount;
  }
}
void main() {
  Bank bank=Bank();
  var acc1=bank.createAccount(1, "nak");
  if (acc1!=null) {
    acc1.credit(500);
    print(acc1.balance());
    acc1.withdraw(200);
    print(acc1.balance());
  }
}
