import 'dart:io';
import 'package:mysql1/mysql1.dart';

Future<void> repeated_function() async {
  // ... Inside an async function
  final conn = await MySqlConnection.connect(
    ConnectionSettings(
      host: '127.0.0.1',
      port: 3306,
      user: 'root',
      password: 'ROOT2456',
      db: 'bank_system',
      useSSL: false,
    ),
  );

  stdout.write('Enter your account number: ');
  int acc_no = int.parse(stdin.readLineSync()!);

  await conn.query('INSERT INTO users () VALUES (?)');
}
