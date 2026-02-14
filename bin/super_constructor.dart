// tidak hanya untuk mengakses method atau field yang ada di parent class, kata kunci super juga bisa digunakan untuk mengakses constructor milik parent class
// namun syaratnya untuk mengakses parent class constructor, kita harus mengaksesnya di dalam class child constructor
// memanggil super constructor hanya bisa dilakukan dalam bentuk redirecting constructor

class Manager{             //class parent
  String? name;
  String? department;

  Manager(this.name, this.department);          //constructor dari class parent

  void sayHello(String name){
    print("hello $name, my name is manager ${this.name}");
  }
}

class Employee extends Manager{                   //class child
  String? umur;

  Employee(String name, String umur) : super(name, "Employee"){    //constructor dari class child menggunakan redirecting constructor
    print("constructor employee dipanggil");
  }                                                      

  @override
  void sayHello(String name){
    print("hello $name, my name is ${this.name} and i am employee");
  }  
}

void main(){
  
  var manager = Manager("Ripaldi", "IT");          //membuat object manager dari class parent
  manager.sayHello("abia");

  var employee = Employee("jovfrin", "22");         //membuat object employee dari class child
  employee.sayHello("ripaldi");


}