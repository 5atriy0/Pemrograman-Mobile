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