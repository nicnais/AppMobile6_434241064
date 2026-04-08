import 'dart:io';

void main() {
  List<String> dataList = [];

  for (int i = 0; i < 5; i++) {
    stdout.write("Index ${i}: ");
    String x = stdin.readLineSync()!;
      dataList.add(x);
  }

  print("Data yang dimasukkan: ");
  for (int i = 0; i < 5; i++) {
    print("Index ${i}: ${dataList[i]}");
  }

  dataList[3] = "f";
  print("Data setelah Index 3 diubah: ");
  for (int i = 0; i < 5; i++) {
    print("Index ${i}: ${dataList[i]}");
  }

  dataList.removeAt(4);
  print("Data setelah Index 4 dihapus: ");
  for (int i = 0; i < dataList.length; i++) {
    print("Index ${i}: ${dataList[i]}");
  }
}