// polymorphism berasal dari bahasa yunani yang berarti banyak bentuk
// dalam OOP, polymorphism adalah kemampuan sebuah object berubah bentuk menjadi bentuk lain
// polymorphism erat hubungannya dengan inheritance, karena polymorphism bisa terjadi karena adanya inheritance


class Employee{
  String? name;

  Employee(this.name);        
}

class Manager extends Employee{
  Manager(String name) : super(name);

}


class VicePresident extends Manager{          
  VicePresident(String name) : super(name);
}

void sayHello(Employee employee){                 //membuat method polymorphism sayHello yang menerima parameter Employee
  print("hello ${employee.name}");
}


void main(){
  Employee employee = Employee("Ripaldi");        //membuat object employee dari class Employee
  print(employee);
  employee = Manager("jovfrin");                  //membuat object manager dari class Manager dan disimpan di variable employee
  print(employee);
  employee = VicePresident("abia");               //membuat object vicepresident dari class VicePresident dan disimpan di variable employee
  print(employee);

  sayHello(Employee("Ripaldi"));                  //memanggil method sayHello dengan parameter object employee dari class Employee
  sayHello(Manager("jovfrin"));                   //memanggil method sayHello dengan parameter object manager dari class Manager
  sayHello(VicePresident("abia"));                //memanggil method sayHello dengan parameter object vicepresident dari class VicePresident
}