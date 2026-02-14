// kadang kita ingin mengakses method yang terdapat di class parent yang sudah terlanjur kita override di class child
// untuk mengakses method milik class parent, kita bisa menggunakan kata kunci super
// sederhananya, super digunakan untuk mengakses milik class parent
// tidak hanya method, field milik class parent pun bisa diakses menggunakan kata kunci super

class Manager{                  //class parent
  String? name;

  void sayHello(String name){                         //method sayHello dari class parent
    print("hello $name, my name is manager ${this.name}");
  }
}

class Employee extends Manager{                         //class child
  String? umur;

  @override
  void sayHello(String name){                         //method sayHello dari class child
    print("hello $name, my name is ${this.name} and i am employee");
  }

  void sayHelloToManager(String name){                //method sayHelloToManager dari class child
    super.sayHello(name);                             //mengakses method sayHello dari class parent menggunakan super keyword
  }
}

void main(){
  var manager = Manager();                        //membuat object manager dari class parent
  manager.name = "Ripaldi";
  manager.sayHello("abia");

  var employee = Employee();                      //membuat object employee dari class child
  employee.name = "jovfrin";
  employee.umur = "22";
  employee.sayHello("ripaldi");
  employee.sayHelloToManager("abia");             //memanggil method sayHelloToManager dari class child menggunakan super keyword
}