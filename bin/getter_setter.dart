// encapsulation artiya memastikan data sensitif sebuah object tersembunyi dari akses luar
// hal ini bertujuan agar kita bisa menjaga agar data sebuah object tetap baik dan valid
// untuk mencapai ini, biasanya kita akan membuat semua field yang tidak bisa diakses dari luar
// agar bisa diubah, kita akan menyediakan method untuk mengubah dan mendapatkan field tersebut
// method untuk mendapatkan field disebut getter
// method untuk mengubah field disebut setter

// proses encapsulation sudah dibuat standarisasinya, dimana kita bisa menggunakan getter dan setter method
// getter adalah function yang dibuat untuk mengambil data field 
// setter adalah function yang dibuat untuk mengubah data field
// untuk getter, kita bisa menggunakan kata kunci get
// untuk setter, kita bisa menggunakan kata kunci set

import 'data/rectangle.dart';           //mengimport class Rectangle dari folder data dan file rectangle.dart

void main(){
  var rectangle = Rectangle();           //membuat object rectangle dari class Rectangle
  rectangle.width = 100;               //memanggil setter width untuk mengubah nilai _width karena dia private
  rectangle.length = 200;              //memanggil setter length untuk mengubah nilai _length karena dia private
  print(rectangle.width);              //memanggil getter width untuk mengambil nilai _width karena dia private
  print(rectangle.length);             //memanggil getter length untuk mengambil nilai _length karena dia private


  var rectangle2 = Rectangle2();       //membuat object rectangle2 dari class Rectangle2
  rectangle2.width = 1;              //memanggil setter width untuk mengubah nilai _width karena dia private
  rectangle2.length = -1;             //memanggil setter length untuk mengubah nilai _length karena dia private (tidak akan diubah karena ada validasi)
  print(rectangle2.width);             //memanggil getter width untuk mengambil nilai _width karena dia private
  print(rectangle2.length);            //memanggil getter length untuk mengambil nilai _length karena dia private
}


// note: getter dan setter tidak wajib digunakan, bisa juga tidak digunakan atau tidak perlu
// dalam bahasa pemrograman seperti java atau c#, penggunaaan setter dan getter sudah menjadi sesuatu yang lumrah, hal ini karena
// mengakses field atau method sangatlah berbeda, oleh karena itu setter dan getter selalu dibuat
// di dart hal ini tidak berlaku, jika isi getter dan setter hanya melakukan redirect data ke field, disarankan tidak perlu menggunakan setter dan getter
// namun jika kita ingin melakukan validasi data saat mengambil atau mengubah data, maka kita boleh menggunakan setter dan getter
