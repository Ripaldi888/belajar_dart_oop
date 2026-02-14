// import adalah kemampuan untuk menggunakan class, function atau variable yang berada di file lain
// untuk menggunakan class, function atau variable yang berada di file lain, kita perlu melakukan import
// import sangat cocok digunakan ketika kode program kita sudah banyak dan ditempatkan di banyak file berbeda

import 'data/category.dart';    //mengimport class Category dari folder data dan file category.dart

void main(){  
  var category = Category("1", "Electronics");  //membuat object category dari class Category
  print(category.id);   //output: 1
  print(category.name); //output: Electronics
}