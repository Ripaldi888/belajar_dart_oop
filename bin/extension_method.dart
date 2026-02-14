// extension method adalah kemampuan untuk menambahkan method ke class yang sudah ada
// hal ini kadang digunakan jika misal class nya adalah milik class dari library yang bukan kita yang buat
// membuat extension method hampir mrip dengan membuat class, namun kita perlu menggunakan kata kunci extension
// diikuti nama extension lalu diikuti kata kunci on dan nama class yang ingin ditambahkan methodnya

class Person{
  String name = "Guest";
  int age = 0;
}


extension PersonExtension on Person{
  void sayGoodBye(String paramName){
    print("hai $paramName, saya $name berumur $age tahun");
  }
}

void main() {
  Person person1 = Person();
  person1.name = "Ripaldi";
  person1.age = 19;
  person1.sayGoodBye("abia");
}