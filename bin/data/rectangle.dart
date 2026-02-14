// ini hanya contoh saja, tidak akan digunakan
// file ini akan digunakan untuk demonstrasi getter dan setter


class Rectangle{              //class rectangle
  int _width = 0;             //private field
  int _length = 0;            //private field

  int get width {               //getter untuk mengambil nilai _width        
    return _width;              
  }

  set width(int value){         //setter untuk mengubah nilai _width
    _width = value;
  }

  int get length{                //getter untuk mengambil nilai _length
    return _length;
  }

  set length(int value){          //setter untuk mengubah nilai _length
    _length = value;
  }

}


//setter dan getter expression body
// jika getter dan setter yang kita buat isinya hanya mengambil dan mengubah field, disarankan untuk menggunakan expression body
// expression body adalah cara singkat untuk membuat getter dan setter, cara membuatnya mirip seperti anonymous function

class Rectangle2{
  int _width = 1;                               //private field
  int _length = 1;                              //private field

  int get width => _width;                        //getter expression body
  set width(int value){
    if(value >= 1){
      _width = value;
    }
  }

  int get length => _length;                      //getter expression body
  set length(int value){
    if(value >= 1){
      _length = value;
    }
  }     
}