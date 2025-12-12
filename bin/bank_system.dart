import 'dart:io';

import 'package:bank_system/bank_system.dart';
import 'package:bank_system/cashout.dart';
import 'package:bank_system/deposit_money.dart';
import 'package:mysql1/mysql1.dart';

void main() async {
  MySqlConnection? conn;
  conn = await MySqlConnection.connect(
    ConnectionSettings(
      host: '127.0.0.1',
      port: 3306,
      user: 'root',
      password: 'ROOT2456',
      db: 'bank_system',
      useSSL: false,
    ),
  );
  while (true) {
    stdout.write('Enter your choice: \n');

    stdout.write('Type new for creating an new account: \n');

    stdout.write('Type add for depositing money: \n');

    stdout.write('Type cashout for withdraw: \n');

    // stdout.write('Type change for changing account: \n');

    stdout.write('Type end for existing this process: \n');

    String val = stdin.readLineSync()!;
    switch (val) {
      case 'new':
        await get_new_user(conn);
        break;

      case 'add':
        await paisa_jama(conn);
        break;

      case 'cashout':
        await kharcha(conn);
        break;

      case 'end':
        return;

      default:
        print('Invalid choice, try again.');
    }
  }
}
