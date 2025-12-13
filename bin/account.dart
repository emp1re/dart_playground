class UserAccount{
  final String account_id;
  final String name;
  final String created_at = DateTime.now().toString();
  String email;
  String password;
  static int login_attempts = 0;

  UserAccount.SuperAdmin(): this(
    name: 'Super', 
    email: 'example@gmail.com', 
    password: 'SuperAdmin123', 
    account_id: '0000-0000-0000-0000',
    );

  UserAccount({required this.name, 
    required this.email, 
    required this.password, 
    required this.account_id,
    });

  void displayInfo(){
    print('\n');
    print('\tAccount ID: $account_id');
    print('\tName: $name');
    print('\tEmail: $email');
    print('\tCreated At: $created_at');
    print('\n');
  }
  
  void login(String email, String password){
    if (login_attempts >= 3) {
      print('Account locked due to too many failed login attempts.');
      return;
    }

    if(this.email == email && this.password == password){
      print('Login successful');
      login_attempts = 0;
    } else {
      login_attempts += 1;
      print('Login failed. Attempt: $login_attempts');
    }

  }

  void updatePassword(String oldPassword, String newPassword){
    if(this.password == oldPassword){
      this.password = newPassword;
      print('Password updated successfully.');
    } else {
      print('Old password is incorrect.');
    }
  }

}

class AccountStorage{
  static final List<UserAccount> _accounts = [];

  static void addAccount(UserAccount account){
    _accounts.add(account);
  }

  static List<UserAccount> get accounts => _accounts;
}