// import 'dart:io';
// import 'dart:math';
// import 'package:random_string_generator/random_string_generator.dart';

// import 'package:mysql1/mysql1.dart';

// Future<void> repeated_function() async {
//   // ... Inside an async function
//   final conn = await MySqlConnection.connect(
//     ConnectionSettings(
//       host: '127.0.0.1',
//       port: 3306,
//       user: 'root',
//       password: 'ROOT2456',
//       db: 'bank_system',
//       useSSL: false,
//     ),
//   );
//   print('connected with sql');

//   Future<void> get_new_user() async {
//     late String flname;
//     int age;

//     stdout.write('\nEnter your name: ');
//     flname = stdin.readLineSync()!;

//     stdout.write('\nEnter your age: ');
//     age = int.parse(stdin.readLineSync()!);
//     if (age < 18) {
//       print('Not eligible for opening an account');
//     } else {
//       void isValidEmail() {
//         String email;
//         final emailRegex = RegExp(
//           r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
//         );
//         do {
//           stdout.write('\nEnter your email: ');
//           email = stdin.readLineSync()!;
//           if (!emailRegex.hasMatch(email)) {
//             print('Invalid email format. Please try again.\n');
//           } else {
//             print('Your email account is successfully saved');
//           }
//         } while (!emailRegex.hasMatch(email));
//       }

//       isValidEmail();
//       void check_password() {
//         var passcode;
//         do {
//           stdout.write('\nEnter your password: ');
//           passcode = stdin.readLineSync()!;

//           if (passcode.length < 6 || passcode.length > 10) {
//             print(
//               'password should contain more then 6 values and less then 15 values',
//             );
//           } else {
//             print('Your password is successfully saved');
//           }
//         } while (passcode.length < 6 || passcode.length > 15);
//       }

//       check_password();

//       // try{
//       //   await conn.query('')
//       // }

//       void types_account() {
//         stdout.write('To create fixed account type 1: \n');
//         stdout.write('To create saving account type 2: \n');
//         stdout.write('To create current account type 3: \n');
//         stdout.write('To create demate account type 4: \n');
//         stdout.write('Enter your choice: \n');

//         int acc_type = int.parse(stdin.readLineSync()!);

//         switch (acc_type) {
//           case 1:
//             print('Fixed account created successfully');
//             break;

//           case 2:
//             print('Saving account created successfully');
//             // paisa_jama();
//             break;

//           case 3:
//             print('Current account created successfully');
//             break;

//           case 4:
//             print('Demate account created successfully');
//         }
//       }

//       types_account();

//       String account_Generate() {
//         final generator = RandomStringGenerator(
//           fixedLength: 10, // length of account number
//           hasDigits: true, // allow digits
//           hasAlpha: false, // no alphabets
//           hasSymbols: false, // no special symbols
//         );
//         String store_acc = generator.generate();
//         print('\nHere is your account number : $store_acc');
//         return store_acc;
//       }

//       account_Generate();
//     }
//   }

//   get_new_user();
//   await conn.query(
//     'INSERT INTO bank_customer(acc, Name, Age, Email, Password, Type_of_acc, balance) VALUES (?, ?, ?, ?, ?, ?, ?)',
//     [store_acc, flname, age, email, passcode, acc_type, 0.0],
//   );
// }

// lib/bank_system.dart
import 'dart:io';
import 'package:random_string_generator/random_string_generator.dart';
import 'package:mysql1/mysql1.dart';

/// Collects input from user and inserts a new customer using the provided conn.
/// IMPORTANT: this function does NOT open or close the connection.
Future<void> get_new_user(MySqlConnection conn) async {
  // 1) collect inputs (synchronous console I/O)
  stdout.write('\nEnter your name: ');
  final String name = stdin.readLineSync() ?? '';

  stdout.write('Enter your age: ');
  final int age = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (age < 18) {
    print('Not eligible for opening an account');
    return;
  }

  // email validation
  final emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  String email;
  do {
    stdout.write('Enter your email: ');
    email = stdin.readLineSync() ?? '';
    if (!emailRegex.hasMatch(email)) {
      print('Invalid email. Try again.');
    }
  } while (!emailRegex.hasMatch(email));

  // password (6..15 chars)
  String password;
  do {
    stdout.write('Enter password (6-15 chars): ');
    password = stdin.readLineSync() ?? '';
    if (password.length < 6 || password.length > 15) {
      print('Invalid length. Try again.');
    }
  } while (password.length < 6 || password.length > 15);

  // account type
  int accType;
  do {
    stdout.write('Account type - 1:Fixed 2:Saving 3:Current 4:Demate -> ');
    accType = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
  } while (accType < 1 || accType > 4);

  // generate account number (string)
  final generator = RandomStringGenerator(
    fixedLength: 10,
    hasDigits: true,
    hasAlpha: false,
    hasSymbols: false,
  );
  final String accountNo = generator.generate();
  print('Generated account number: $accountNo');

  // 2) Insert into DB using the provided connection (parameterized query)
  // NOTE: we insert the account as a string. Ensure your DB column `acc`
  // is VARCHAR (preferred) or BIGINT (if you store numeric).
  try {
    final res = await conn.query(
      'INSERT INTO bank_customer (acc, Name, Age, Email, Password, Type_of_acc, balance) '
      'VALUES (?, ?, ?, ?, ?, ?, ?)',
      [accountNo, name, age, email, password, accType, 0.0],
    );

    print('Inserted successfully. insertId = ${res.insertId}');
    print('Account number: $accountNo  (save this for login/deposits)');
  } catch (e, st) {
    print('DB Insert error: $e\n$st');
  }
}
