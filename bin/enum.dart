// Enum merupakan fitur untuk membuat tipe data yang sudah jelas nilainya
// untuk membuat enum, kita bisa menggunakan kata kunci enum
// contohnya seperti gender, status, dll nah biasa dibuat dalam bentuk enum

enum CustomerLevel{                     //membuat enum
  regular, premium, vip                 //membuat nilai dari enum
}

class Customer{
  String name;
  CustomerLevel level;                    //membuat field dengan tipe data enum

  Customer(this.name, this.level);        //constructor
}

void main(){
  var customer = Customer("Ripaldi", CustomerLevel.regular);  //membuat object dari class Customer
  print(customer.name);                   //mencetak field name dari object customer
  print(customer.level);                  //mencetak field level dari object customer

  var customer2 = Customer("abia", CustomerLevel.premium);    //membuat object dari class Customer
  print(customer2.name);                  //mencetak field name dari object customer
  print(customer2.level);                 //mencetak field level dari object customer

  var customer3 = Customer("jovfrin", CustomerLevel.vip);        //membuat object dari class Customer
  print(customer3.name);                  //mencetak field name dari object customer
  print(customer3.level);                 //mencetak field level dari object customer

  print(CustomerLevel.values);            //mencetak semua nilai dari enum
}