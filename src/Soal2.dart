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
