import 'dart:io';
import 'package:mysql1/mysql1.dart';
// import 'package:bank_system/databse_integration/get_acc_no.dart';

Future<void> paisa_jama(MySqlConnection conn) async {
  double balance = 0.0;
  int acc_no;
  stdout.write('Enter your account number: ');
  acc_no = int.parse(stdin.readLineSync()!);

  Results result = await conn.query(
    'select acc from bank_customer where acc = ?',
    [acc_no],
  ); //here Result is a class created by mysql1 library
  // in simple terms it can hold multiple rows at a time and it is a type like int, double etc.
  if (result.isEmpty) {
    print('Account number is incorrect');
  } else {
    stdout.write('Enter amount: ');
    double amount = double.parse(
      stdin.readLineSync()!,
    ); // declare of user input amount variable

    Results bal_res = await conn.query(
      'select balance from bank_customer where acc = ?',
      [acc_no],
    );
    print('before transaction');
    double old_balance = bal_res.first['balance'];
    stdout.write(old_balance);
    print('\n');
    /*bal_res.first['balance']
    balRes.first['balance']

      Means:
      From that row, give me the value in the column balance.

      Example:

      5000.0
          whole line Means:

      "Get my old balance from the database and store it in a variable called oldBalance."

      If database says the balance was 5000.0, then:

      oldBalance = 5000.0 */
    double new_balance = old_balance + amount;
    await conn.query('update bank_customer set balance = ? where acc = ?', [
      new_balance,
      acc_no,
    ]);
    print('Deposited successfully');
    print('After transaction');
    stdout.write(new_balance);
  }
}
