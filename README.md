<h1 align="center">LAPORAN PRAKTIKUM</h1>
<h2 align="center">Pengantar Bahasa Pemrograman Dart - Bagian 3</h2>

<p align="center">
  <img src="https://3.bp.blogspot.com/-whSxEvHuEds/VOBUC7I5NNI/AAAAAAAAAUY/qfk23ch5o_c/s1600/logo_polinema_by_adminkerapolinema-d3b0ojd.jpg" alt="Logo Polinema" width="150">
</p>

---

<div align="center">

### **Dosen Pembimbing:**
**Habibie Ed Dien, S.Kom., M.T.**

---

### **Disusun oleh:**
**Nama**  : Satriyo Bagus Susianto  
**NIM**   : 2341720249  
**Kelas** : TI-3F  
**Program Studi** : D-4 Teknik Informatika

---

### **Alamat Kampus:**
Politeknik Negeri Malang  
Jl. Soekarno Hatta No.9, Jatimulyo, Kec. Lowokwaru, Kota Malang, Jawa Timur 65141  
**Phone** : (0341) 404424, 404425  
**Email** : [Polinema.ac.id](https://www.polinema.ac.id)

</div>

---

# TUGAS PRAKTIKUM

## Soal 1

Silakan selesaikan Praktikum 1 sampai 5, lalu dokumentasikan berupa screenshot hasil pekerjaan Anda beserta penjelasannya!

---

### Praktikum 1: Eksperimen Tipe Data List

#### Langkah 1:

Ketik atau salin kode program berikut ke dalam void main().

```dart
void main() {
  var list = [1, 2, 3];
  assert(list.length == 3);
  assert(list[1] == 2);
  print(list.length);
  print(list[1]);

  list[1] = 1;
  assert(list[1] == 1);
  print(list[1]);
}
```

Output:

![Output Langkah 1](img/Praktikum-1/Langkah-1.png)

#### Langkah 2:

Silakan coba eksekusi (Run) kode pada langkah 1 tersebut. Apa yang terjadi? Jelaskan!

Kode tersebut berjalan tanpa error. Awalnya, list diinisialisasi sebagai [1, 2, 3]. Program pertama-tama mencetak panjang list (3), kemudian mencetak elemen pada indeks 1 (2). Selanjutnya, nilai elemen pada indeks 1 diubah (dimutasi) menjadi 1, sehingga list kini menjadi [1, 1, 3]. Karena semua kondisi assert berhasil, program dilanjutkan dan diakhiri dengan mencetak nilai elemen pada indeks 1 yang baru (1). Dengan demikian, output yang dihasilkan program ini secara berurutan adalah 3, 2, dan 1.

#### Langkah 3:

Ubah kode pada langkah 1 menjadi variabel final yang mempunyai index = 5 dengan default value = null. Isilah nama dan NIM Anda pada elemen index ke-1 dan ke-2. Lalu print dan capture hasilnya.

```dart
void main() {
  final list = List<dynamic>.filled(6, null);

  list[1] = "Satriyo Bagus Susianto";
  list[2] = "2341720249";

  print(list);
}
```

Output:

![Output Langkah 3](img/Praktikum-1/Langkah-3.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki.

Pada awalnya, jika kita langsung membuat list dengan List.filled(6, null) tanpa menentukan tipe datanya, Dart akan menganggapnya sebagai List<Null>. Hal ini akan menyebabkan error saat kita mencoba memasukkan data String (seperti nama dan NIM) ke dalamnya, karena list tersebut hanya diizinkan untuk menampung nilai null. Untuk memperbaikinya, kita harus secara eksplisit mendeklarasikan tipe list menjadi List<dynamic>. Tipe dynamic memungkinkan setiap elemen dalam list untuk diisi dengan tipe data apa pun. Dengan perbaikan ini, program berhasil membuat list final dengan panjang 6 (yang berarti memiliki indeks dari 0 hingga 5), mengisi indeks ke-1 dan ke-2 dengan nama dan NIM, dan mencetak hasilnya ke konsol tanpa error. Elemen lainnya tetap memiliki nilai null sesuai default value yang ditentukan.

---

### Praktikum 2: Eksperimen Tipe Data Set

#### Langkah 1:

Ketik atau salin kode program berikut ke dalam fungsi main().

```dart
void main() {
  var halogens = {'fluorine', 'chlorine', 'bromine', 'iodine', 'astatine'};
  print(halogens);
}
```

Output:

![Output langkah 1](img/Praktikum-2/Langkah-1.png)

#### Langkah 2:

Silakan coba eksekusi (Run) kode pada langkah 1 tersebut. Apa yang terjadi? Jelaskan! Lalu perbaiki jika terjadi error.

Kode sudah benar untuk membuat sebuah Set of String. Set adalah sebuah koleksi yang tidak terurut dan hanya menyimpan nilai-nilai yang unik. Perintah print(halogens) kemudian menampilkan semua elemen yang ada di dalam Set tersebut ke konsol.

#### Langkah 3:

Tambahkan kode program berikut, lalu coba eksekusi (Run) kode Anda.

```dart
void main() {
  // Variabel dari Langkah 1
  var halogens = {'fluorine', 'chlorine', 'bromine', 'iodine', 'astatine'};
  print('Isi variabel halogens: $halogens');
  print('------------------------------------');

  // Variabel dari Langkah 3
  var names1 = <String>{};
  Set<String> names2 = {};

  names1.add("Satriyo Bagus Susianto");
  names1.add("2341720249");

  names2.addAll(["Satriyo Bagus Susianto", "2341720249"]);

  print('Isi variabel names1: $names1');
  print('Isi variabel names2: $names2');
}
```

Output:

![Output langkah 3](img/Praktikum-2/Langkah-3.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki namun tetap menggunakan ketiga variabel tersebut. Tambahkan elemen nama dan NIM Anda pada kedua variabel Set tersebut dengan dua fungsi berbeda yaitu .add() dan .addAll(). Untuk variabel Map dihapus, nanti kita coba di praktikum selanjutnya.

Pada names1, kita menggunakan fungsi .add() untuk menambahkan nama dan NIM satu per satu. Pada names2, kita menggunakan fungsi .addAll() yang memungkinkan penambahan beberapa elemen sekaligus dari sebuah koleksi lain (dalam kasus ini, sebuah List). Hasil akhirnya menunjukkan kedua Set tersebut kini berisi nama dan NIM yang sama, meskipun ditambahkan dengan dua fungsi yang berbeda.

---

### Praktikum 3: Eksperimen Tipe Data Maps

#### Langkah 1:

Ketik atau salin kode program berikut ke dalam fungsi main().

```dart
void main() {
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

  print(gifts);
  print(nobleGases);
}
```

Output:

![Output langkah 1](img/Praktikum-3/Langkah-1.png)

#### Langkah 2:

Silakan coba eksekusi (Run) kode pada langkah 1 tersebut. Apa yang terjadi? Jelaskan! Lalu perbaiki jika terjadi error.

Kode tersebut berhasil dieksekusi untuk mendefinisikan Map. Sebuah Map adalah koleksi yang menyimpan data dalam format pasangan key-value. Pada variabel gifts, key bertipe String dan value bisa bertipe String maupun int. Dart mengatasinya dengan memberi tipe Map<String, Object>. Begitu pula dengan nobleGases, di mana key bertipe int dan value juga bisa String atau int, sehingga tipenya menjadi Map<int, Object>.

#### Langkah 3:

Tambahkan kode program berikut, lalu coba eksekusi (Run) kode Anda.

```dart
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
```

Output:

![Output langkah 3](img/Praktikum-3/Langkah-3.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki.
Tambahkan elemen nama dan NIM Anda pada tiap variabel di atas (gifts, nobleGases, mhs1, dan mhs2). Dokumentasikan hasilnya dan buat laporannya!

Kode di atas melakukan update atau perubahan nilai pada Map yang sudah ada dan menambahkan data baru (nama dan NIM) ke dalam keempat Map tersebut menggunakan sintaks map[key] = value.

---

### Praktikum 4: Eksperimen Tipe Data List: Spread dan Control-flow Operators

#### Langkah 1:

Ketik atau salin kode program berikut ke dalam fungsi main().

```dart
void main() {
  var list = [1, 2, 3];
  var list2 = [0, ...list];
  print(list);
  print(list2);
  print(list2.length);
}
```

Output:

![Output langkah 1](img/Praktikum-4/Langkah-1.png)

#### Langkah 2:

Silakan coba eksekusi (Run) kode pada langkah 1 tersebut. Apa yang terjadi? Jelaskan! Lalu perbaiki jika terjadi error.

Pesan error ini muncul karena program mencoba mencetak variabel list1, padahal yang dideklarasikan di baris pertama adalah list (tanpa angka 1).

Setelah error diperbaiki, program berjalan lancar. Kode ini mendemonstrasikan Spread Operator (...). Operator ini "membuka" atau "menyebarkan" elemen dari list ([1, 2, 3]) dan memasukkannya ke dalam list2. Hasilnya, list2 menjadi sebuah list baru yang berisi elemen 0, diikuti oleh semua elemen dari list. Panjang list2 pun menjadi 4.

#### Langkah 3:

Tambahkan kode program berikut, lalu coba eksekusi (Run) kode Anda.

``` dart
void main() {
  // Langkah 3
  var list1 = [1, 2, null]; // list1 dideklarasikan terlebih dahulu
  print(list1);
  var list3 = [0, ...?list1];
  print(list3.length);

  // Menambahkan list NIM menggunakan Spread Operator
  var nim = ['2', '3', '4', '1', '7', '2', '0', '2', '4', '9'];
  var gabunganNim = ['NIM', 'Saya', ...nim];
  print(gabunganNim);
}
```

Output:

![Output langkah 3](img/Praktikum-4/Langkah-3.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki. Tambahkan variabel list berisi NIM Anda menggunakan Spread Operators. Dokumentasikan hasilnya dan buat laporannya!

Kode tersebut error karena variabel list1 belum pernah dideklarasikan. Setelah list1 dideklarasikan, program berjalan. Kode ini menunjukkan Null-aware Spread Operator (...?). Operator ini bekerja seperti spread biasa, namun lebih aman. Jika variabel list1 ternyata bernilai null, operator ...? akan mencegah error dan tidak menambahkan elemen apapun. Pada contoh di atas, list1 tidak null, sehingga semua elemennya (termasuk null itu sendiri) ditambahkan ke list3, menghasilkan panjang 4. Pada bagian dokumentasi, sebuah list nim yang berisi digit NIM digabungkan dengan list lain menggunakan spread operator untuk membentuk list gabunganNim.

#### Langkah 4:

Tambahkan kode program berikut, lalu coba eksekusi (Run) kode Anda.

```dart
void main() {
  // Langkah 4
  // Skenario 1: promoActive = true
  bool promoActive = true;
  var nav = ['Home', 'Furniture', 'Plants', if (promoActive) 'Outlet'];
  print('Jika promoActive true: $nav');

  // Skenario 2: promoActive = false
  promoActive = false;
  nav = ['Home', 'Furniture', 'Plants', if (promoActive) 'Outlet'];
  print('Jika promoActive false: $nav');
}
```

Output:

![Output langkah 4](img/Praktikum-4/Langkah-4.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki. Tunjukkan hasilnya jika variabel promoActive ketika true dan false.

Program tidak mengenali variabel promoActive karena belum dideklarasikan. Setelah variabel promoActive dideklarasikan sebagai bool, program berhasil. Fitur Collection If memungkinkan kita untuk menambahkan sebuah elemen ke dalam list secara kondisional. Jika kondisi di dalam if bernilai true, maka elemen tersebut ('Outlet') akan dimasukkan ke dalam list nav. Jika false, elemen tersebut akan diabaikan.

#### Langkah 5:

Tambahkan kode program berikut, lalu coba eksekusi (Run) kode Anda.

```dart
void main() {
  // Langkah 5
  // Skenario 1: login sebagai 'Manager'
  String login = 'Manager';
  var nav2 = ['Home', 'Furniture', 'Plants', if (login == 'Manager') 'Inventory'];
  print("Jika login 'Manager': $nav2");

  // Skenario 2: Kondisi lain, login sebagai 'User'
  login = 'User';
  nav2 = ['Home', 'Furniture', 'Plants', if (login == 'Manager') 'Inventory'];
  print("Jika login 'User': $nav2");
}
```

Output:

![Output langkah 5](img/Praktikum-4/Langkah-5.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki. Tunjukkan hasilnya jika variabel login mempunyai kondisi lain.

Terdapat dua error: Undefined name 'login' dan Expected ')' before 'case'. Sintaks if (login case 'Manager') tidak valid untuk digunakan langsung di dalam list literal. Cara yang umum dan benar adalah menggunakan pengecekan kesetaraan (==). Setelah login dideklarasikan dan sintaks if diperbaiki menjadi if (login == 'Manager'), kode berjalan dengan benar. Mirip seperti Collection If, ini memungkinkan kita mengontrol elemen yang akan dimasukkan ke dalam list berdasarkan nilai dari sebuah variabel. Pada kode ini, elemen 'Inventory' hanya akan ditambahkan ke nav2 jika nilai variabel login adalah 'Manager'.

#### Langkah 6:

Tambahkan kode program berikut, lalu coba eksekusi (Run) kode Anda.

```dart
void main() {
  // Langkah 6
  var listOfInts = [1, 2, 3];
  var listOfStrings = ['#0', for (var i in listOfInts) '#$i'];
  assert(listOfStrings[1] == '#1');
  print(listOfStrings);
}
```

Output:

![Output langkah 6](img/Praktikum-4/Langkah-6.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki. Jelaskan manfaat Collection For dan dokumentasikan hasilnya.

Kode ini berjalan lancar. Perintah assert juga berhasil karena listOfStrings[1] memang bernilai '#1'. Fitur ini disebut Collection For. Manfaat utamanya adalah untuk membangun sebuah list baru dari elemen-elemen list lain dengan cara yang sangat ringkas dan mudah dibaca. Pada contoh ini, for (var i in listOfInts) melakukan iterasi (perulangan) pada setiap elemen listOfInts. Untuk setiap angka i, ia menghasilkan string baru '#$i' dan menambahkannya ke listOfStrings. Ini adalah cara yang lebih elegan dibandingkan menggunakan loop for konvensional di luar deklarasi list.

---

### Praktikum 5: Eksperimen Tipe Data Records

#### Langkah 1:

Ketik atau salin kode program berikut ke dalam fungsi main().

```dart
void main() {
  // Langkah 1
  var record = ('first', a: 2, b: true, 'last');
  print(record);
}
```

Output:

![Output langkah 1](img/Praktikum-5/Langkah-1.png)

#### Langkah 2:

Silakan coba eksekusi (Run) kode pada langkah 1 tersebut. Apa yang terjadi? Jelaskan! Lalu perbaiki jika terjadi error.

Kode ini berhasil dieksekusi karena sintaksnya benar untuk membuat sebuah Record. Record adalah tipe data bawaan yang memungkinkan kita untuk mengelompokkan beberapa nilai dengan tipe yang berbeda ke dalam satu objek tunggal tanpa perlu membuat class khusus. Record ini memiliki dua field posisional ('first' dan 'last') dan dua field bernama (a dan b). Perintah print() menampilkan isi record dengan format standar, di mana field posisional dicantumkan terlebih dahulu, diikuti oleh field yang bernama.

#### Langkah 3:

Tambahkan kode program berikut di luar scope void main(), lalu coba eksekusi (Run) kode Anda.

```dart
// Langkah 3
// Diletakkan di luar main()
(int, int) tukar((int, int) record) {
  var (a, b) = record;
  return (b, a);
}

void main() {
  // Langkah 3
  var recordAwal = (10, 20);
  print('Record sebelum ditukar: $recordAwal');

  var recordSetelahDitukar = tukar(recordAwal);
  print('Record setelah ditukar: $recordSetelahDitukar');
}
```

Output:

![Output langkah 3](img/Praktikum-5/Langkah-3.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki. Gunakan fungsi tukar() di dalam main() sehingga tampak jelas proses pertukaran value field di dalam Records.

Saat hanya menambahkan fungsi tukar() di luar main(), program akan berjalan tanpa error, namun juga tidak menghasilkan output apapun. Ini terjadi karena fungsi tersebut baru didefinisikan dan belum pernah dipanggil atau digunakan. Fungsi tukar didefinisikan untuk menerima sebuah record berisi dua integer dan mengembalikan record baru dengan posisi integer tersebut ditukar. Di dalam main(), kita membuat recordAwal dengan nilai (10, 20). Kemudian, kita memanggil fungsi tukar() dengan recordAwal sebagai argumen. Fungsi tersebut menggunakan pattern destructuring (var (a, b) = record;) untuk membongkar nilai record ke dalam variabel a dan b, lalu mengembalikan record baru (b, a). Hasilnya menunjukkan bahwa nilai-nilai di dalam record telah berhasil ditukar.

#### Langkah 4:

Tambahkan kode program berikut di dalam scope void main(), lalu coba eksekusi (Run) kode Anda.

```dart
void main() {
  // Langkah 4
  // Record type annotation in a variable declaration:
  (String, int) mahasiswa;

  // Inisialisasi (perbaikan dari error)
  mahasiswa = ('Satriyo Bagus Susianto', 2341720249);

  print(mahasiswa);
}
```

Output:

![Output langkah 4](img/Praktikum-5/Langkah-4.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki. Inisialisasi field nama dan NIM Anda pada variabel record mahasiswa di atas. Dokumentasikan hasilnya dan buat laporannya!

Kode ini error karena Dart memiliki fitur null safety, yang melarang penggunaan variabel yang belum diinisialisasi (diberi nilai awal). Kode ini menunjukkan cara mendeklarasikan variabel mahasiswa dengan anotasi tipe record (String, int), yang berarti record tersebut harus berisi String pada posisi pertama dan int pada posisi kedua. Error null safety terjadi karena variabel tersebut langsung dipanggil oleh print() sebelum memiliki nilai. Perbaikannya adalah dengan melakukan inisialisasi, yaitu memberikan nilai pada variabel mahasiswa sesuai dengan tipenya (sebuah String untuk nama dan sebuah int untuk NIM) sebelum variabel tersebut digunakan.

#### Langkah 5:

Tambahkan kode program berikut di dalam scope void main(), lalu coba eksekusi (Run) kode Anda.

```dart
void main() {
  // Langkah 5
  var mahasiswa2 = ('Satriyo Bagus Susianto', a: 2341720249, b: true, 'last');

  print(mahasiswa2.$1);
  print(mahasiswa2.a);
  print(mahasiswa2.b);
  print(mahasiswa2.$2);
}
```

Output:

![Output langkah 5](img/Praktikum-5/Langkah-5.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki. Gantilah salah satu isi record dengan nama dan NIM Anda, lalu dokumentasikan hasilnya dan buat laporannya!

Kode ini berhasil dieksekusi dan menunjukkan cara mengakses setiap field di dalam sebuah record. Record mahasiswa2 telah dimodifikasi di mana field posisional pertama diisi dengan nama dan field bernama a diisi dengan NIM, yang kemudian berhasil diakses dan dicetak secara individual.

---

## Soal 2

Jelaskan yang dimaksud Functions dalam bahasa Dart!

Functions dalam Dart adalah blok kode yang dapat digunakan kembali untuk melakukan tugas tertentu. Mereka membantu menstrukturkan kode menjadi lebih rapi, mudah dibaca, dan menghindari pengulangan (prinsip DRY - Don't Repeat Yourself). Setiap program Dart memiliki setidaknya satu fungsi, yaitu main(), yang merupakan titik awal eksekusi program. Semua fungsi di Dart mengembalikan sebuah nilai; jika tidak ada nilai yang ditentukan secara eksplisit, maka secara default akan mengembalikan null.

---

## Soal 3

Jelaskan jenis-jenis parameter di Functions beserta contoh sintaksnya!

Dart memiliki dua jenis parameter utama: positional dan named. Parameter positional adalah parameter yang nilainya diberikan berdasarkan urutan posisinya. Jenis ini bisa bersifat required (wajib diisi) atau optional (tidak wajib) yang ditandai dengan kurung siku [], contohnya void dataDiri(String nama, [int? umur]). Sebaliknya, parameter named adalah parameter yang nilainya diberikan berdasarkan namanya dan tidak terikat oleh posisi. Parameter ini ditandai dengan kurung kurawal {} dan bisa bersifat optional atau diwajibkan dengan kata kunci required, seperti pada void login({required String username, String password = '123'}).

---

## Soal 4

Jelaskan maksud Functions sebagai first-class objects beserta contoh sintaknya!

Maksud dari functions sebagai first-class objects adalah bahwa fungsi diperlakukan seperti objek atau variabel biasa. Artinya, sebuah fungsi dapat disimpan dalam sebuah variabel, dijadikan sebagai argumen untuk fungsi lain, dan dikembalikan sebagai hasil dari fungsi lain. Kemampuan ini sangat penting untuk pemrograman fungsional dan memungkinkan penulisan kode yang lebih fleksibel dan dinamis. Contohnya adalah saat menggunakan metode forEach pada List, di mana kita melewatkan sebuah fungsi sebagai argumennya: list.forEach(print);.

---

## Soal 5

Apa itu Anonymous Functions? Jelaskan dan berikan contohnya!

Anonymous Functions, sering juga disebut lambda atau closure, adalah fungsi yang tidak memiliki nama. Fungsi ini biasanya dibuat untuk tugas-tugas singkat yang tidak memerlukan deklarasi fungsi formal dan sering kali digunakan sebagai argumen untuk fungsi tingkat tinggi (higher-order functions). Sintaksnya ringkas dan ditulis langsung di tempat ia dibutuhkan. Contohnya, saat memetakan list integer menjadi list string: var listAngka = [1, 2, 3]; var listString = listAngka.map((angka) => 'Nilai: $angka').toList();. Bagian (angka) => 'Nilai: $angka' adalah sebuah anonymous function.

---

## Soal 6

Jelaskan perbedaan Lexical scope dan Lexical closures! Berikan contohnya!

Lexical scope adalah aturan di mana scope atau jangkauan sebuah variabel ditentukan secara statis oleh lokasinya di dalam kode (di dalam kurung kurawal {}). Sebuah fungsi dapat mengakses variabel di dalam lingkupnya sendiri dan juga di lingkup induknya. Sementara itu, Lexical closure adalah sebuah objek fungsi yang "mengingat" variabel-variabel dari lingkup di sekitarnya (lexical scope-nya), bahkan jika fungsi induknya sudah selesai dieksekusi. Jadi, scope adalah aturannya, sedangkan closure adalah fungsi yang mengimplementasikan aturan tersebut dengan "menutup" akses ke variabel-variabel tersebut. Contohnya:

```dart
Function buatPenambah(int tambah) {
  return (int i) => i + tambah; // Ini adalah closure
}
var tambahDua = buatPenambah(2); // Closure ini 'mengingat' bahwa tambah = 2
print(tambahDua(5)); // Hasilnya 7
```

---

## Soal 7

Jelaskan dengan contoh cara membuat return multiple value di Functions!

Cara modern dan paling direkomendasikan untuk mengembalikan beberapa nilai (multiple values) dari sebuah fungsi di Dart adalah dengan menggunakan Records. Record adalah struktur data anonim dan immutable yang dapat mengelompokkan beberapa nilai sekaligus. Anda cukup mendefinisikan tipe kembalian fungsi sebagai sebuah record dan mengembalikan nilainya di dalam tanda kurung (). Penerima kemudian dapat mengakses nilai-nilai tersebut menggunakan pattern matching atau getters posisional ($1, $2, dst.).
Contohnya:

```dart
(String, int) getInfoMahasiswa() {
  return ('Satriyo Bagus Susianto', 2341720249);
}

var info = getInfoMahasiswa();
print('Nama: ${info.$1}, NIM: ${info.$2}');

```



