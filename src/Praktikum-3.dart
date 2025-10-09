void main() {
  // Langkah 1
  var gifts = {
  // Key:    Value
  'first': 'partridge',
  'second': 'turtledoves',
  'fifth': 1
  };

  var nobleGases = {
    2: 'helium',
    10: 'neon',
    18: 2,
  };

  // Langkah 3
  var mhs1 = Map<String, String>();
  gifts['first'] = 'partridge';
  gifts['second'] = 'turtledoves';
  gifts['fifth'] = 'golden rings'; // Update nilai 'fifth' dari 1 menjadi 'golden rings'

  var mhs2 = Map<int, String>();
  nobleGases[2] = 'helium';
  nobleGases[10] = 'neon';
  nobleGases[18] = 'argon'; // Update nilai 18 dari 2 menjadi 'argon'

  gifts['nama'] = 'Satriyo Bagus Susianto';
  gifts['nim'] = '2341720249';

  nobleGases[1] = 'Satriyo Bagus Susianto';
  nobleGases[20] = '2341720249';

  mhs1['nama'] = 'Satriyo Bagus Susianto';
  mhs1['nim'] = '2341720249';

  mhs2[1] = 'Satriyo Bagus Susianto';
  mhs2[2] = '2341720249';

  print("Isi Map gifts: \n$gifts");
  print("\nIsi Map nobleGases: \n$nobleGases");
  print("\nIsi Map mhs1: \n$mhs1");
  print("\nIsi Map mhs2: \n$mhs2");
}