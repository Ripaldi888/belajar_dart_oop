// saat kita membuat class yang abstract, kita bisa membuat abstract method juga di dalam class abstract tersebut
// saat kita membuat sebuah abstract method, kita tidak boleh membuat block method untuk method tersebut
// artinya abstract method wajib di override di class child

abstract class Animal {
  //abstract class
  String? name; //field

  void run(); //abstract method
}

class Cat extends Animal {
  //class child
  @override
  void run() {
    //override abstract method
    print("cat $name is running");
  }
}

void main() {
  var kucing = Cat(); //membuat object kucing dari class Cat
  kucing.name = "Milo"; //mengisi field name
  kucing.run(); //memanggil method run()
}
