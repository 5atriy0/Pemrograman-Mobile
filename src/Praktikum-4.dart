void main() {
  // // Langkah 1
  // var list = [1, 2, 3];
  // var list2 = [0, ...list];
  // print(list);
  // print(list2);
  // print(list2.length);

  // // Langkah 3
  // var list1 = [1, 2, null]; // list1 dideklarasikan terlebih dahulu
  // print(list1);
  // var list3 = [0, ...?list1];
  // print(list3.length);

  // // Menambahkan list NIM menggunakan Spread Operator
  // var nim = ['2', '3', '4', '1', '7', '2', '0', '2', '4', '9'];
  // var gabunganNim = ['NIM', 'Saya', ...nim];
  // print(gabunganNim);

  // // Langkah 4
  // // Skenario 1: promoActive = true
  // bool promoActive = true;
  // var nav = ['Home', 'Furniture', 'Plants', if (promoActive) 'Outlet'];
  // print('Jika promoActive true: $nav');

  // // Skenario 2: promoActive = false
  // promoActive = false;
  // nav = ['Home', 'Furniture', 'Plants', if (promoActive) 'Outlet'];
  // print('Jika promoActive false: $nav');

  // // Langkah 5
  // // Skenario 1: login sebagai 'Manager'
  // String login = 'Manager';
  // var nav2 = ['Home', 'Furniture', 'Plants', if (login == 'Manager') 'Inventory'];
  // print("Jika login 'Manager': $nav2");

  // // Skenario 2: Kondisi lain, login sebagai 'User'
  // login = 'User';
  // nav2 = ['Home', 'Furniture', 'Plants', if (login == 'Manager') 'Inventory'];
  // print("Jika login 'User': $nav2");

  // Langkah 6
  var listOfInts = [1, 2, 3];
  var listOfStrings = ['#0', for (var i in listOfInts) '#$i'];
  assert(listOfStrings[1] == '#1');
  print(listOfStrings);
}