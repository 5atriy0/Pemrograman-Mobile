


<h1 align="center">LAPORAN PRAKTIKUM</h1>
<h2 align="center">Pengantar Bahasa Pemrograman Dart - Bagian 2</h2>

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

Silakan selesaikan Praktikum 1 sampai 3, lalu dokumentasikan berupa screenshot hasil pekerjaan beserta penjelasannya!

---

### Praktikum 1: Menerapkan Control Flows ("if/else")

#### Langkah 1:

Ketik atau salin kode program berikut ke dalam fungsi main().

```dart
void main() {
  String test = "test2";
  if (test == "test1") {
    print("Test1");
  } else If (test == "test2") {
    print("Test2");
  } Else {
    print("Something else");
  }

  if (test == "test2") print("Test2 again");
}
```
Output:

![Output Langkah 1](img/Praktikum1/Langkah1-Salah.png)

#### Langkah 2:

Silakan coba eksekusi (Run) kode pada langkah 1 tersebut. Apa yang terjadi? Jelaskan!

Error terjadi karena Dart bersifat case-sensitive, sehingga penulisan keyword harus huruf kecil (`if`, `else if`, `else`). Penggunaan huruf besar seperti `If` atau `Else` dianggap sebagai nama variabel/fungsi yang tidak ada dan memicu error.

Kode setelah diperbaiki:

```dart
void main() {
  String test = "test2";
  if (test == "test1") {
    print("Test1");
  } else if (test == "test2") {
    print("Test2");
  } else {
    print("Something else");
  }

  if (test == "test2") print("Test2 again");
}
```

Output:

![Output setelah kode diperbaiki](img/Praktikum1/Langkah1-Benar.png)

#### Langkah 3:

Tambahkan kode program berikut, lalu coba eksekusi (Run) kode Anda.

```dart
void main() {
  String test = "test2";
  if (test == "test1") {
    print("Test1");
  } else if (test == "test2") {
    print("Test2");
  } else {
    print("Something else");
  }

  if (test == "test2") print("Test2 again");

  String test = "true";
  if (test) {
    print("Kebenaran");
  }
}
```
Output:

![Output Langkah 3](img/Praktikum1/Langkah3-Salah.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki namun tetap menggunakan if/else.

Error muncul karena variabel `test` dideklarasikan ulang dalam scope yang sama (seharusnya cukup dideklarasikan sekali lalu nilainya diubah), dan karena kondisi `if` tidak dievaluasi sebagai boolean murni. Perbaikannya adalah:

- Gunakan satu deklarasi `test` saja lalu ubah nilainya tanpa redeklarasi.
- Pastikan setiap kondisi menghasilkan `bool`, misalnya `test == "true"` atau konversi string ke boolean.

Kode setelah diperbaiki:

```dart
void main() {
  String test = "test2";
  if (test == "test1") {
    print("Test1");
  } else if (test == "test2") {
    print("Test2");
  } else {
    print("Something else");
  }

  if (test == "test2") print("Test2 again");

  test = "true";
  if (test == "true") {
    print("Kebenaran");
  } else {
    print("Kesalahan");
  }

  if (test == "true") print("Kebenaran lagi");
}
```

Output:

![Output kode setelah diperbaiki](img/Praktikum1/Langkah3-Benar.png)

---

### Praktikum 2: Menerapkan Perulangan "while" dan "do-while"

#### Langkah 1:

Ketik atau salin kode program berikut ke dalam fungsi main().

```dart
void main() {
  while (counter < 33) {
    print(counter);
    counter++;
  }
}
```

Output:

![Output Langkah 1](img/Praktikum2/Langkah1-Salah.png)

#### Langkah 2:

Silakan coba eksekusi (Run) kode pada langkah 1 tersebut. Apa yang terjadi? Jelaskan! Lalu perbaiki jika terjadi error.

Kode menghasilkan error `undefined name counter`, karena variabel `counter` belum ditambahkan.

Kode setelah diperbaiki:

```dart
void main() {
  int counter = 0;
  while (counter < 33) {
    print(counter);
    counter++;
  }
}
```

Output:

![Output kode setelah diperbaiki](img/Praktikum2/Langkah1-Benar.png)

#### Langkah 3:

Tambahkan kode program berikut, lalu coba eksekusi (Run) kode Anda.

```dart
void main() {
  int counter = 0;
  while (counter < 33) {
    print(counter);
    counter++;
  }

  do {
  print(counter);
  counter++;
  } while (counter < 77);
}
```

Output:

![Output langkah 3](img/Praktikum2/Langkah3.png)

Apa yang terjadi ? Jika terjadi error, silakan perbaiki namun tetap menggunakan do-while.

Kode mencetak angka `0` hingga `32` menggunakan while loop, kemudian angka `33` hingga `76` menggunakan do-while loop, dan berhenti sebelum angka `77`.

---

### Praktikum 3: Menerapkan Perulangan "for" dan "break-continue"

#### Langkah 1:

Ketik atau salin kode program berikut ke dalam fungsi main().

```dart
void main() {
  for (Index = 10; index < 27; index) {
  print(Index);
  }
}
```

Output:

![Output langkah 1](img/Praktikum3/Langkah1-Salah.png)

#### Langkah 2:

Silakan coba eksekusi (Run) kode pada langkah 1 tersebut. Apa yang terjadi? Jelaskan! Lalu perbaiki jika terjadi error.

Kesalahan terjadi karena variabel `Index` tidak dideklarasikan dengan tipe data dan terdapat inkonsistensi penulisan (`Index` vs `index`). Juga tidak ada increment `i++`.

Kode setelah diperbaiki:

```dart
void main() {
  for (int index = 10; index < 27; index++) {
  print(index);
  }
}
```

Output:

![Output kode setelah diperbaiki](img/Praktikum3/Langkah1-Benar.png)

#### Langkah 3:

Tambahkan kode program berikut di dalam for-loop, lalu coba eksekusi (Run) kode Anda.

```dart
If (Index == 21) break;
Else If (index > 1 || index < 7) continue;
print(index);
```

Apa yang terjadi ? Jika terjadi error, silakan perbaiki namun tetap menggunakan for dan break-continue.

- `if` dan `else if` harus menggunakan huruf kecil.
- Gunakan variabel `index` yang konsisten.
- Logika `continue` dengan `index > 1 && index < 7` tidak pernah terpenuhi karena loop dimulai dari `index = 10`.
- Jika tetap menggunakan `||`, maka semua iterasi dari `10–20` akan terkena `continue`, sehingga tidak menghasilkan output.

Kode setelah diperbaiki:

```dart
void main() {
  for (int index = 10; index < 27; index++) {
    if (index == 21) {
      break;
    } else if (index > 1 && index < 7) {
      continue;
    }
  print(index);
  }
}
```

Output:

![Output langkah 3](img/Praktikum3/Langkah3.png)

---

## Soal 2

Buatlah sebuah program yang dapat menampilkan bilangan prima dari angka 0 sampai 201 menggunakan Dart. Ketika bilangan prima ditemukan, maka tampilkan nama lengkap dan NIM Anda.

---

Kode:

```dart
void main() {
  String nama = "Satriyo Bagus Susianto";
  String nim = "2341720249";

  for (int i = 0; i <= 201; i++) {
    if (isPrima(i)) {
      print("Bilangan prima: $i -> $nama - $nim");
    } else {
      print("Bilangan bukan prima: $i");
    }
  }
}

bool isPrima(int n) {
  if (n < 2) return false;
  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }
  return true;
}
```

Output:

![Output kode soal 2](img/Soal2/Output.png)