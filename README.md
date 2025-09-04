# TUGAS PRAKTIKUM

## Soal 1
Modifikasilah kode pada baris 3 di VS Code atau Editor Code favorit Anda berikut ini agar mendapatkan keluaran (output) sesuai yang diminta!

Kode Dart sebelum dimodifikasi:

```dart
void main() {
  for (int i = 0; i < 10; i++) {
    print('hello $(i + 2)');
  }
}
```

Kode Dart setelah dimodifikasi:

```dart
void main() {
  for (int i = 0; i < 10; i++) {
    print("Nama saya adalah Satriyo, sekarang berumur ${18 - i}");
  }
}
```

Output:

![Output Soal 1](img/OutputSoal1.png)

## Soal 2
Mengapa sangat penting untuk memahami bahasa pemrograman Dart sebelum kita menggunakan framework Flutter ? Jelaskan!

Jawaban:
Karena Flutter dibangun sepenuhnya dengan bahasa dart. Semua logika, widget, state management, hingga interaksi antar-komponen ditulis menggunakan Dart. Jika kita tidak menguasai dasar-dasar Dart, seperti variabel, fungsi, perulangan, class, objek, dan konsep OOP, maka kita akan kesulitan memahami cara kerja Flutter.

## Soal 3
Rangkumlah materi dari codelab ini menjadi poin-poin penting yang dapat Anda gunakan untuk membantu proses pengembangan aplikasi mobile menggunakan framework Flutter.

Jawaban:
Bahasa Dart merupakan inti dari framework Flutter, sehingga pemahaman Dart menjadi dasar penting dalam pengembangan aplikasi mobile. Dart dirancang sebagai bahasa modern dengan fitur productive tooling, garbage collection, type-safe, serta portabilitas tinggi yang memungkinkan kode berjalan di berbagai platform, baik web melalui JavaScript maupun native ARM/x86. Sejak diluncurkan pada tahun 2011 dan stabil di tahun 2013, Dart telah berevolusi dari fokus pada pengembangan web menjadi fondasi utama untuk Flutter, terutama setelah hadirnya Dart 2.0 di tahun 2018. Cara kerja Dart mendukung dua mode eksekusi, yaitu Just-In-Time (JIT) yang berguna saat pengembangan karena mendukung debugging dan hot reload, serta Ahead-Of-Time (AOT) yang menghasilkan performa tinggi pada aplikasi produksi. Struktur bahasa Dart mirip dengan C dan JavaScript sehingga relatif mudah dipahami, namun tetap memiliki kekuatan penuh bahasa berorientasi objek (OOP) dengan konsep class, objek, inheritance, encapsulation, dan polymorphism. Semua tipe data di Dart adalah objek sehingga operator dapat didefinisikan ulang sesuai kebutuhan. Untuk berlatih, pengembang dapat menggunakan DartPad sebagai tool online atau menjalankan kode secara lokal menggunakan perintah dart run. Program Dart selalu dimulai dari function main(), di mana function berdiri sendiri sedangkan method terikat pada class. Kesimpulannya, memahami Dart akan sangat mempermudah dalam menguasai Flutter karena seluruh komponen Flutter ditulis dengan bahasa ini; penguasaan dasar sintaks, OOP, serta cara kerja kompilasi JIT dan AOT akan membuat pengembangan aplikasi lebih produktif, cepat, sekaligus menghasilkan performa yang optimal.

## Soal 4
Buatlah penjelasan dan contoh eksekusi kode tentang perbedaan Null Safety dan Late variabel !

Jawaban:
Dart punya fitur null safety yang mencegah error akibat penggunaan variabel bernilai null tanpa sengaja. Secara default, variabel di Dart tidak boleh null kecuali didefinisikan dengan tanda tanya ?. Misalnya String? nama; berarti variabel nama bisa bernilai null. Fitur ini penting karena membantu mencegah bug seperti NullPointerException.
Sementara itu, late variable digunakan ketika kita ingin mendeklarasikan variabel tanpa langsung memberi nilai, tapi kita yakin variabel tersebut akan diisi sebelum dipakai. Kata kunci late memberitahu Dart bahwa variabel tidak null, hanya saja nilainya diberikan belakangan.

Kode Dart Null Safety:

```dart
void main() {
  // Variabel biasa tidak boleh null
  String nama = "Satriyo";
  print(nama);

  // Variabel nullable (bisa null)
  String? alamat;
  alamat = null;
  print(alamat);
}
```

Output:

![Output Kode Null Safety](img/OutputNullSafety.png)

Kode Dart Late Variable:

```dart
void main() {
  late String namaLengkap;

  // Variabel late
  namaLengkap = "Satriyo Bagus";
  print(namaLengkap);
}
```

Output:

![Output Kode Late Variable](img/OutputLateVariable.png)

