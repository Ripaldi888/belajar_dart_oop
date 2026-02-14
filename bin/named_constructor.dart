// constructor hanya bisa dibuat satu saja, mirip seperti function atau method, kita tidak bisa membuat beberapa dengan nama yang sama
// namun terdapat fitur yang bernama named constructor, yaitu constructor dengan nama yang berbeda
// dengan menggunakan named constructor, kita bisa membuat beberapa constructor dengan nama yang berbeda
// untuk membuatnya kita bisa menggunakan namaClass.namaConstructor nya
// named constructor bisa lebih dari satu


class Person{
  String name = 'guest';
  String? address;
  final String country = 'Indonesia';

  Person(String paramName, String paramAddress){      //constructor
    name = paramName; 
    address = paramAddress;

  } 

  Person.withAddress(this.address);    //named constructor

  Person.withName(this.name);     //named constructor

  Person.withNameAndAddress(this.name, this.address);     //named constructor


  void sayHello(String paramName){
    print("hello $paramName, saya $name saya tinggal di $address");
  }

  void garis(){
    print("============");
  }

}

void main(){
  var person1 = Person("Ripaldi", "Jakarta");           // cara menggunakan  constructor
  print(person1.name);
  print(person1.address);
  print(person1.country);
  person1.sayHello("abia");
  person1.garis();

  var person2 = Person.withAddress("Jakarta");           // cara menggunakan named constructor
  print(person2.name);
  print(person2.address);
  print(person2.country);
  person2.sayHello("abia");
  person2.garis();

  var person3 = Person.withName("Ripaldi");           // cara menggunakan named constructor
  print(person3.name);
  print(person3.address);
  print(person3.country);
  person3.sayHello("abia");
  person3.garis();

  var person4 = Person.withNameAndAddress("Ripaldi", "Jakarta");           // cara menggunakan named constructor
  print(person4.name);
  print(person4.address);
  print(person4.country);
  person4.sayHello("abia");
}