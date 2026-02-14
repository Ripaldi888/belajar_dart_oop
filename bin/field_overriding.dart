// field overriding adalah kemampuan mendeklarasikan ulang field di child class, yang sudah ada di parent class
// saaat kita melakukan proses overriding tersebut, secara otomatis ketika kita membuat object dari class child, 
// field yang di class parent tidak bisa diakses lagi
// saat melakukan field overriding, kita harus pastikan deklarasi fieldnya harus sama dengan parent class nya

class Manager{
  String name = "Manager";

  void sayHello(String name){
    print("hello $name, my name is ${this.name}");
  }
}

@override   //bisa pakai keyword ini bisa juga tidak
class Employee extends Manager{           //deklarasi fieldnya harus sama dengan parent class nya
  String name = "Employee";
}

void main(){
  var manager = Manager();
  print(manager.name);
  manager.sayHello('ripaldi');

  var employee = Employee();
  print(employee.name);
  employee.sayHello('jovfrin');
}