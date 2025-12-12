import 'dart:io';

import 'package:bank_system/databse_integration/get_acc_no.dart';
import 'package:mysql1/mysql1.dart';

Future<void> kharcha(MySqlConnection conn) async {
  double new_balance = 0.0, old_balance = 0.0;
  int acc_no;

  stdout.write('Enter your account number: ');
  acc_no = int.parse(stdin.readLineSync()!);

  Results c_results = await conn.query(
    'select acc from bank_customer where acc = ?',
    [acc_no],
  );

  if (c_results.isEmpty) {
    print('Incorrect account number');
  } else {
    Results old_balance_res = await conn.query(
      'select balance from bank_customer where acc = ?',
      [acc_no],
    );

    old_balance = old_balance_res.first['balance'];
    stdout.write('Current balance is: $old_balance \n');

    stdout.write('Enter amount: ');
    int amount = int.parse(
      stdin.readLineSync()!,
    ); // declare of user input amount variable
    if (amount > 0) {
      new_balance = old_balance - amount;
    }
    if (new_balance < 0.0) {
      print('Insufficient balance');
      print('Please re-enter the amount\n');
    } else {
      await conn.query('update bank_customer set balance = ? where acc = ?', [
        new_balance,
        acc_no,
      ]);

      print('cashedout successfully');
      stdout.write('Available balance is: $new_balance \n');
    }
  }
}
