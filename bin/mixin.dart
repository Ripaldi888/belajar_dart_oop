// mixin merupakan reusable code yang bisa digunakan di kelas lain tanpa harus terkendala oleh pewarisan
// mixin mirip melakukan copy paste code di beberapa tempat, namun dengan cara yang lebih baik
// dengan mixin kita bisa membuat, kode yang sama pada beberapa class
// satu class bisa menambahkan lebih dari satu mixin, sama seperti interface
// untuk membuat mixin, kita menggunakan kata kunci mixin
// untuk menggunakan mixin, kita bisa menggunakan kata kunci with, diikuti dengan nama mixin yang ingin digunakan

mixin Playable{             //membuat mixin Playable
  String? name;

  void play(){
    print('play $name');
  }
}

mixin Stoppable{               //membuat mixin Stoppable
  String? name;

  void stop(){
    print('stop $name');
  }
}

class Video with Playable, Stoppable{        //menggunakan mixin Playable dan Stoppable (bisa lebih dari 1) dan menggunakan keyword with

}                                            //jadi class Video memiliki field name, method play, dan method stop




void main(){
  var video = Video();                    //membuat object video dari class Video
  video.name = "Video 1";                 //mengubah nilai field name
  video.play();                           //memanggil method play
  video.stop();                           //memanggil method stop
  

}



