// method overriding adalah kemampuan mendeklarasikan ulang method di child class, yang sudah ada di class parent
// saat kita melakukan proses overriding tersebut, secara otomatis ketika kita membuat object dari class child,
// method yang di class parent tidak bisa diakses lagi
// saat melakukan method overriding, kita harus pastikan deklarasi methodnya harus sama dengan class parent nya

class Manager{
  String? name;

  void sayHello(String name){
    print("hello $name, my name is manager ${this.name}");
  }
}

class Employee extends Manager{
  String? umur;

  @override   //bisa pakai keyword ini bisa juga tidak               //menandakan bahwa method ini melakukan overriding
  void sayHello(String name){                                      //deklarasi methodnya harus sama dengan class parent nya
    print("hello $name, my name is ${this.name} and i am employee");
  }
}

void main(){
  var manager = Manager();
  manager.name = "Ripaldi";
  manager.sayHello("abia");

  var employee = Employee();
  employee.name = "jovfrin";
  employee.umur = "22";
  employee.sayHello("ripaldi");
}