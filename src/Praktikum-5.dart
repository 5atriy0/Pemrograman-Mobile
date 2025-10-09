// // Langkah 3
// // Diletakkan di luar main()
// (int, int) tukar((int, int) record) {
//   var (a, b) = record;
//   return (b, a);
// }

void main() {
  // // Langkah 1
  // var record = ('first', a: 2, b: true, 'last');
  // print(record);

  // // Langkah 3
  // var recordAwal = (10, 20);
  // print('Record sebelum ditukar: $recordAwal');

  // var recordSetelahDitukar = tukar(recordAwal);
  // print('Record setelah ditukar: $recordSetelahDitukar');

  // // Langkah 4
  // // Record type annotation in a variable declaration:
  // (String, int) mahasiswa;

  // // Inisialisasi (perbaikan dari error)
  // mahasiswa = ('Satriyo Bagus Susianto', 2341720249);

  // print(mahasiswa);

  // Langkah 5
  var mahasiswa2 = ('Satriyo Bagus Susianto', a: 2341720249, b: true, 'last');

  print(mahasiswa2.$1);
  print(mahasiswa2.a);
  print(mahasiswa2.b);
  print(mahasiswa2.$2);
}