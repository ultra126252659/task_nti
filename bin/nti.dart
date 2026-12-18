import 'dart:io';

class UserInfo {
  final String name;
  final String phone;

  UserInfo(this.name, this.phone);
}

void printSeats(List<List<String>> seats) {
  print('\nTheater Seats:');
  for (final row in seats) {
    print(row.join(' '));
  }
  print('');
}

void printUsers(Map<String, UserInfo> bookings) {
  print('\nUsers Booking Details:');
  if (bookings.isEmpty) {
    print('No seats booked yet.\n');
    return;
  }
  bookings.forEach((seatKey, user) {
    print('Seat $seatKey: ${user.name} - ${user.phone}');
  });
  print('');
}

void main() {
  const int rows = 5;
  const int cols = 5;

  final List<List<String>> seats = List.generate(
    rows,
        (_) => List.filled(cols, 'E'),
  );

  final Map<String, UserInfo> bookings = {};

  print('"Welcome To Our Theater"\n');

  while (true) {
    print('press 1 to book new seat');
    print('press 2 to show the theater seats');
    print('press 3 to show users data');
    print('press 4 to exit');
    stdout.write('input=>');

    final String? choice = stdin.readLineSync()?.trim();

    if (choice == '1') {
      print("Enter row (1-5) or 'exit' to quit: ");
      stdout.write('input=>');
      final String? rowInput = stdin.readLineSync()?.trim();

      if (rowInput == null || rowInput.toLowerCase() == 'exit') {
        print('');
        continue;
      }

      final int? row = int.tryParse(rowInput);
      if (row == null) {
        print('Invalid row input.\n');
        continue;
      }

      print('Enter column (1-5): ');
      stdout.write('input=>');
      final int? col = int.tryParse(stdin.readLineSync()?.trim() ?? '');
      if (col == null) {
        print('Invalid column input.\n');
        continue;
      }

      if (row < 1 || row > rows || col < 1 || col > cols) {
        print('Seat out of range! Please choose row and column between 1 and 5.\n');
        continue;
      }

      if (seats[row - 1][col - 1] == 'B') {
        print('Sorry, Seat $row,$col is already booked!\n');
        continue;
      }

      print('Enter your name: ');
      stdout.write('input=>');
      final String name = stdin.readLineSync()?.trim() ?? '';

      print('Enter your phone number: ');
      stdout.write('input=>');
      final String phone = stdin.readLineSync()?.trim() ?? '';

      seats[row - 1][col - 1] = 'B';
      bookings['$row,$col'] = UserInfo(name, phone);

      print('Seat booked successfully!\n');
    } else if (choice == '2') {
      printSeats(seats);
    } else if (choice == '3') {
      printUsers(bookings);
    } else if (choice == '4') {
      printSeats(seats);
      printUsers(bookings);
      print('"See You Back"');
      break;
    } else {
      print('Invalid choice. Please select 1, 2, 3, or 4.\n');
    }
  }
}