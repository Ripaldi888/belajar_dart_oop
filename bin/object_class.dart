// setiap class yang kita buat secara otomatis adalah turunan dari class object, kecuali null
// walaupun tidak secara langsung kita eksplisit menyebutkan extends object, tapi secara otomatis akan membuat class kita extend object
// bisa dikatakan class object adalah superclass untuk semua class 

class Person{}

void main(){
  var number = 100;
  print(number.toString());       //method toString() ini adalah method milik class object 

  var person = Person();          //membuat object person dari class Person
  print(person.toString());       //method toString() ini adalah method milik class object 
}