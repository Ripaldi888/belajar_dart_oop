// saat kita mebuat class yang tidak pernah berubah datanya(immutable data), ada baiknya kita buat constructor nya dalam bentuk constant
// untuk membuat constant constructor kita bisa gunakan kata kunci const
// keuntungan saat menggunakan constant constructor adalah, ketika kita ingin membuat constant object, secara otomatis object yang sama 
//akan digunakan sehingga tidak memakan banyak memori


class ImmutablePoint{
  final int x;
  final int y;

  const ImmutablePoint(this.x, this.y);             //constant constructor
}

void main(){
  var point1 = const ImmutablePoint(1, 1);          //constant object
  var point2 = const ImmutablePoint(1, 1);          //constant object

  print(point1 == point2);  //true, karena object yang sama digunakan
}