class LawyerModle
{
  late String name;
  late String email;
  late String password;
  late String phone;
  late String age;
  late String idcard;
  late String address;
  late String? image;
  late String? cv;
  late String? rating;
  late String uId;


  LawyerModle({required this.name, required this.email,
    required this.password, required this.phone, required this.age,
    required this.idcard, required this.address,  this.image,this.cv,
    this.rating,required this.uId
  });

  LawyerModle.formjson(Map<String,dynamic>json)
  {
    name=json['name'];
    email=json['email'];
    password=json['password'];
    phone=json['phone'];
    idcard=json['idcard'];
    address=json['address'];
    image=json['image'];
    cv=json['cv'];
    rating=json['rating'];
    uId=json['uId'];
  }
  Map<String,dynamic>tomap()
  {
    return
      {
        "name":name,
        "email":email,
        "password":password,
        "phone":phone,
        "idcard":idcard,
        "address":address,
        "image":image,
        "cv":cv,
        "rating":rating??"0",
        "uId":uId,
      };
  }


}