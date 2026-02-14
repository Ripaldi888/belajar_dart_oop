// saat menggunakan polymorphism, terkadang kita ingin melakukan konversi tipe data ke tipe data aslinya
// namun agar aman, sebelum melakukan konversi, pastikan kita melakukan type check(pengecekan tipe data), dengan menggunakan keyword is
// hasil operator is adalah boolean, true jika tipe data sesuai, false jika tidak
// untuk melakukan konversi tipe data object, kita bisa menggunakan keyword as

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

// polymorphism dengan type check dan cast
void sayHello(Employee employee){                 
  if (employee is VicePresident){                 //type check
    VicePresident vicePresident = employee as VicePresident;  //cast
    print('Hello vice president ${vicePresident.name}');
  }else if (employee is Manager){               //type check
    Manager manager = employee as Manager;        //cast
    print('Hello manager ${manager.name}');
  }else{
    print('Hello  ${employee.name}');
  }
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

  print(employee is Employee);                    //true
  print(employee is Manager);                     //true
  print(employee is VicePresident);               //true
}