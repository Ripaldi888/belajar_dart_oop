// inheritance atau pewarisan adalah kemampuan untuk menurunkan sebuah class ke class lain
// dalam artian, kita bisa membuat class parent dan class child
// class child, hanya bisa punya satu class parent, namun satu class parent bisa punya banyak class child
// saat sebuah class diturunkan, maka semua field dan method yang ada di class parent akan diwariskan dan dimiliki oleh class child
// untuk melakukan pewarisan, di class child, kita harus menggunakan kata kunci extends lalu diikuti dengan nama class parent nya

class Manager{         //class parent
  String? name;

  void sayHello(String name){
    print('hello $name, my name is ${this.name}');
  }
}

class Employee extends Manager{         //class child
  String? umur;

}

void main(){
  var manager = Manager();                       // mengakses object manager dari class parent
  manager.name = "Ripaldi";
  manager.sayHello("abia");
  

  var employee = Employee();                     // mengakses object employee dari class child
  employee.name = "jovfrin";                
  employee.umur = "22";
  employee.sayHello("ripaldi");                   // mengakses method sayHello dari class parent
}