class Person{                      //class

  String name = "Guest";          //property
  int? age ;
  final String country = "Indonesia";

  void garis() {             //method
    print("==============");
  }

  void sayHello(String paramName){          //method
    print("hello $paramName, saya $name saya berumur $age tahun dan saya tinggal di $country");
  }

}


class Computer{
  void startup() => print("Computer is starting up");     //method short
  void shutdown() => print("Computer is shutting down");

  // String getOperatingSystem(){       //method normal
  //   return "Windows";
  // }

  String getOperatingSystem() => "Windows";       //method expression

   void garis() {             //method
    print("==============");
  }

}





void main() {

  

  Person person1 = Person();            //object
  person1.name = "Ripaldi";
  person1.age = 19;
  // person1.country = "argentina";     // karena ini final tidak bisa diubah

  print(person1.name);
  print(person1.age);
  print(person1.country);
  person1.garis();
  person1.sayHello("abia");

  Person person2 = Person();            //object
  person2.name = "zahra";
  person2.age = 20;


  print(person2.name);
  print(person2.age);
  print(person2.country);
  person2.garis();
  person2.sayHello("riki");

  Person person3 = Person();            //object
  print(person3.name);
  print(person3.age);
  print(person3.country);
  person3.garis();
  person3.sayHello("gatau");


  
  Computer computer1 = Computer();
  computer1.garis();
  computer1.startup();
  computer1.shutdown();
  print(computer1.getOperatingSystem());

}
