import 'dart:io';

void main() {
  Set<String> dataSet = {};

  for (int i = 0; i < 5; i++) {
    stdout.write("Index ${i}: ");
    String x = stdin.readLineSync()!;
      dataSet.add(x);
  }

  print("Data yang dimasukkan: ");
  int index = 0;
  for (String item in dataSet) {
    print("Index ${index}: ${item}");
    index++;
  }

  print('Total data: ${dataSet.length}');

  stdout.write('Masukkan data baru: ');
  String newData = stdin.readLineSync()!;
  dataSet.add(newData);
  print("Data '$newData' berhasil ditambahkan!");

  stdout.write('Masukkan data yang ingin dihapus: ');
  String dataToRemove = stdin.readLineSync()!;
  if (dataSet.remove(dataToRemove)) {
    print("Data '$dataToRemove' berhasil dihapus!");
  } else {
    print("Data '$dataToRemove' tidak ditemukan!");
  }

  stdout.write('Masukkan data yang ingin dicari: ');
  String dataToFind = stdin.readLineSync()!;
  if (dataSet.contains(dataToFind)) {
    print("Data '$dataToFind' ditemukan!");
  } else {
    print("Data '$dataToFind' tidak ditemukan!");
  }
}