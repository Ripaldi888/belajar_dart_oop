// sebelumnya kita sudah tahu bahwa abstract class bisa kita gunakan sebagai kontrak untuk class childnya
// namun sebenarnya yang lebih tepat untuk kontrak adalah interface
// jangan salah sangka bahwa interface disini bukanlah user interface (UI)
// interface mirip seperti abstract class, yang membedakan adalah di interface, semua method otomatis abstract
// untuk mewariskan interface, kita tidak menggunakan kata kuci extends, melainkan impelements

// membuat interface
// hal yang sangat berbeda di dart dan bahasa pemrograman java, php dll adalah saat kita membuat interface
// di dart bisa diambil dari class apapun, saat kita membuat sebuah class, secara otomatis class tersebut merupakan interface untuk class itu sendiri
// interface dari class tersebut, bisa kita gunakan pada class lain jika kita ingin
// maka secara otomatis, kita harus mendeklarasikan semua method dan field yang terdapat pada class tersebut, karena yang 
// kita ambil adalah interfacenya bukan classnya
// anggap saja interface adalah kontrak dari pembuatan class

class Car{
  String name  = "";

  void drive(){}          //method

  int getTire(){          //method
    return 0; 
  }
}

class Avanza implements Car{
  String name = "";                   //harus mendeklarasikan ulang field name

  void drive(){
    print("Avanza is driving");       //harus mendeklarasikan ulang method drive
  }

  int getTire(){
    return 4;                         //harus mendeklarasikan ulang method getTire
  }
}

void main(){
  var avanza = Avanza();
  avanza.name = "Avanza";
  avanza.drive();
  print(avanza.getTire());
}