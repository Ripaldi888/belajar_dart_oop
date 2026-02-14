// hal yang membedakan ketika kita melakukan pewarisan adalah, kita hanya bisa melakukan extends terhadap satu class, namun kita bisa
// melakukan implements terhadap beberapa class
// hal ini dikarenakan sebenarya implements bukanlah melakukan pewarisan, melainkan mendeklarasikan ulang method dan field 
// anggap saja ini seperti membuat class yang berbeda, namun memiliki field dan method yang sama
// untuk melakukan multiple implements, kita bisa gunakan pemisah tanda koma antar class yang kita implements


class Car{
  String name  = "";

  void drive(){}          //method

  int getTire(){          //method
    return 0; 
  }
}


abstract class HasBrand{      // biasanya untuk membuat interface kita menggunakan abstract class
  String getBrand();
}

class Avanza implements Car, HasBrand{
  String name = "";                   //harus mendeklarasikan ulang field name

  String getBrand(){                  //harus mendeklarasikan ulang method getBrand dari interface HasBrand
    return "Toyota";
  }

  void drive(){
    print("Avanza is driving");       //harus mendeklarasikan ulang method drive dari interface Car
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