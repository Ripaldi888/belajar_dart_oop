// saat membuat named constructor, kita bisa memanggil default constructor, atau istilahnya adalah melakukan redirecting constructor
// cara membuat redirecting constructor adalah dengan menambahkan :(titik dua), lalu diikuti dengan memanggil this(parameter)
// diamana this() disini adalah dianggap mengakses default constructor
// saat membuat redirecting constructor, kita tidak bisa menambahkan body pada redirecting constructor tersebut


class Person{
  String name = 'guest';
  String? address;
  final String country = 'Indonesia';

  Person(this.name,this.address);     //constructor utama

  Person.namedConstructor(this.name,this.address);     //named constructor

  Person.withAddress(String address):this(address,"gaada address");     //redirecting constructor

  Person.withName(String name):this(name,"gaada nama");     //redirecting constructor

  Person.withNameAndAddress(String name, String address):this(name,address);     //redirecting constructor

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
  person1.garis();


  var person2 = Person.withAddress("Jakarta");           // cara menggunakan named constructor
  print(person2.name);
  print(person2.address);
  person2.garis();


  var person3 = Person.withName("Ripaldi");           // cara menggunakan named constructor
  print(person3.name);
  print(person3.address);
  person3.garis();


  var person4 = Person.withNameAndAddress("Ripaldi", "Jakarta");           // cara menggunakan named constructor
  print(person4.name);
  print(person4.address);

}