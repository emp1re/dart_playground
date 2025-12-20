import 'dart:math';

class Bank {
  void openAccount() {
    print('Bank account opened.');
  }
}

abstract class Account {
  final int id;
  double _balance;
  List<String> transactions = [];
  
  List<int> nums = [];
  Account(this.id) : _balance = 0.0;

  double get accountBalance => _balance;

  set makeDeposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      nums.length;
      print('Deposited \$${amount.toStringAsFixed(2)}. New balance: \$${_balance.toStringAsFixed(2)}');
    } else {
      print('Deposit amount must be positive.');
    }
  }
  
}

class PersonalAccount extends Account {
  final int id;
  final String name;
  final String email;

  PersonalAccount(this.id, this.name, this.email) : super(id);
}

class BusinessAccount extends Account {
  final int id;
  final String businessName;
  final String taxId;

  BusinessAccount(this.id, this.businessName, this.taxId) : super(id);
}

class Transactions {
  int transactionId = Random().nextInt(10000);
  DateTime date = DateTime.now();

  final Account sender;
  final Account receiver;

  Transactions(this.sender, this.receiver);


  String StartTransaction(double amount) {
    if (amount <= 0){
      return 'Transaction amount must be positive.';
    }
    if (sender.accountBalance < amount) {
      return 'Insufficient funds in sender account.';
    }
    sender._balance -= amount;
    // sender should pay transaction fee
    double fee = TransactionFees.calculateFee(sender, amount);
    sender._balance -= fee;

    receiver._balance += amount;
    String transactionRecord = 'Transaction of \$${amount.toStringAsFixed(2)} from Account ${sender.id} to Account ${receiver.id} on ${date.toIso8601String()}';
    sender.transactions.add(transactionRecord);
    receiver.transactions.add(transactionRecord);
    return transactionRecord;
  }
}

class TransactionFees {
  static const double personalAccountFee = 1.0; 
  static const double businessAccountFeePercentage = 0.01; 

  static double calculateFee(Account account, double amount) {
    if (account is PersonalAccount) {
      return personalAccountFee;
    } else if (account is BusinessAccount) {
      return amount * businessAccountFeePercentage;
    } else {
      throw Exception('Unknown account type');
    }
  }
}
