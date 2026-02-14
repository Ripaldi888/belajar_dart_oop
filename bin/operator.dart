class Orange{

  var quality = 0;

  Orange operator +(Orange orange){
    var result = Orange();
    result.quality = quality + orange.quality;
    return result;

    // ini adalah cara lama 
    // Orange add(Orange other){
    //   var result = Orange();
    //   result.quality = quality + other.quality;
    //   return result;
    // }
  }



}

void main() {
  var orange1 = Orange();
  orange1.quality = 10;

  var orange2 = Orange();
  orange2.quality = 20;

  var orange3 = orange1 + orange2;
  print(orange3.quality);

  
}
