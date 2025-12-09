import 'dart:io';

const double bobotTugas = 0.3;
const double bobotUTS = 0.3;
const double bobotUAS = 0.4;


double hitungNilaiAkhir({required int tugas, required int uts, required int uas}){
  var nilaiAkhir = (tugas * bobotTugas) + (uts * bobotUTS) + (uas * bobotUAS);
  return nilaiAkhir;
}


void tampilkanHasil(double hasil, String NamaMK){
  String grade = '';
  String status = '';

  if(hasil >= 85){
    grade = 'A';
    status = 'LULUS CEMERLANG!';
  } else if(hasil >= 75){
    grade = 'B';
    status = 'LULUS BAIK';
  } else if(hasil >= 60){
    grade = 'C';
    status = "LULUS (Perlu Perbaikan)";
  } else{
    grade = "D";
    status = "TIDAK LULUS";
  }
  
  if(grade == 'A' && hasil < 90){
    status += " *Perlu mencapai 90 untuk beasiswa"; 
  }
  
  print("\n==================================");
  print("Mata Kuliah: ${NamaMK}");
  print("Nilai Akhir Anda: ${hasil.toStringAsFixed(2)}");
  print("Grade: ${grade}");
  print("Status: ${status}");
  print("==================================");
}

void main(){
  print('--- Kalkulator Nilai Mata Kuliah ---');

  stdout.write("Masukkan Mata Kuliah: ");
  final NamaMK = stdin.readLineSync() ?? 'Mata kuliah tidak dikenal';

  stdout.write("Masukkan Nilai Tugas (0-100): ");
  final nilaiTugas = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

  stdout.write("Masukkan Nilai UTS (0-100): ");
  final nilaiUTS = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

  stdout.write("Masukkan Nilai UAS (0-100): ");
  final nilaiUAS = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

  print("\n[Rincian Penilaian]");
  final List<String> komponen = ['Tugas', 'UTS', 'UAS'];
  final List<int> nilai = [nilaiTugas, nilaiUTS, nilaiUAS];

  for(int i = 0; i < komponen.length; i++){
    print("${komponen[i].padRight(6)}: ${nilai[i]}");
  }

  final hasilAkhir = hitungNilaiAkhir(
    tugas: nilaiTugas,
    uts: nilaiUTS,
    uas: nilaiUAS,
  );

  tampilkanHasil(hasilAkhir, NamaMK);
}