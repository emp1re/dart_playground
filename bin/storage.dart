import 'account.dart';


class AccountStorage{
  static final Map<String, UserAccount> _accounts = {};

  static void addAccount(UserAccount account){
    _accounts[account.account_id] = account;
  }

  static UserAccount? getAccount(String accountId){
    return _accounts[accountId];
  }

  static void removeAccount(String accountId){
    _accounts.remove(accountId);
  }

  static List<UserAccount> get allAccounts => _accounts.values.toList();
}
