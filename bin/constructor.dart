// constructor adalah method yang akan dipanggil saat pertama kali object dibuat
// nama constructor harus sama dengan nama class dan tidak membutuhkan kata kunci void atau return value
// ketika kita menambahkan constructor pada class, maka saat membuat object baru, kita wajib mengikuti parameter yang ada di constructor
// constructor tidak bisa dibuat lebih dari satu, kecuali menggunakan named constructor


class Person{

  String name = "guest";
  String? address;
  final String country = "Indonesia";

  Person(String paramName, String paramAddress){      //constructor
    name = paramName; 
    address = paramAddress;

  }

  void sayHello(String paramName){
    print("hello $paramName, saya $name saya tinggal di $address");
  }
}


  void garis(){
    print("==============");
  }



void main(){

  var person1 = Person("Ripaldi", "Jakarta");    //object person1
  person1.sayHello("abia");
  print(person1.name);
  print(person1.address);
  print(person1.country);
  
  garis();


}