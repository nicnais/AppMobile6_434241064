import 'dart:io';

void main(){
  Map<String, String> data={
    'NIM': '',
    'Nama': '',
    'Jurusan': '',
    'IPK': ''
  };

  print('Masukkan jumlah data: ');
  int jumlah = int.parse(stdin.readLineSync()!);

  for(int i=0; i<jumlah; i++){
    stdout.write('Mahasiswa ke-${i+1}\n');
    stdout.write('Masukkan NIM: ');
    String value = stdin.readLineSync()!;
    data['NIM'] = value;
    stdout.write('Masukkan Nama: ');
    value = stdin.readLineSync()!;
    data['Nama'] = value;
    stdout.write('Masukkan Jurusan: ');
    value = stdin.readLineSync()!;
    data['Jurusan'] = value;
    stdout.write('Masukkan IPK: ');
    value = stdin.readLineSync()!;
    data['IPK'] = value;
  }
}