class Computer{

  // String brand = "";

  // void setBrand(String brand){
  //   this.brand = brand;
  // }
  
  void startup() => print("Computer is starting up");
  void shutdown() => print("Computer is shutting down");

  String getBrand(){
    return "Lenovo";
  }

  String getOperatingSystem() => "Windows";

   void garis() {             //method
    print("==============");
  }

}


void main() {

  
  Computer computer1 = Computer();
  computer1.startup();
  computer1.shutdown();
  print(computer1.getOperatingSystem());

}