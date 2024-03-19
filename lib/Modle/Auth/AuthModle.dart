class AuthModle
{
  late String name;
  late String email;
  late String phone;
  late String age;
  late String idcard;
  late String address;
  late String uId;
  late String? image;


  AuthModle({required this.name, required this.email,
       required this.phone, required this.age,
      required this.idcard, required this.address,  this.image,required this.uId
  });

  AuthModle.formjson(Map<String,dynamic>json)
  {
    name=json['name'];
    email=json['email'];
    phone=json['phone'];
    idcard=json['idcard'];
    address=json['address'];
    image=json['image'];
    age=json['age'];
    uId=json['uId'];
  }
  Map<String,dynamic>tomap()
  {
    return
        {
          "name":name,
          "email":email,
          "phone":phone,
          "idcard":idcard,
          "address":address,
          "image":image,
          "age":age,
          "uId":uId,
        };
  }


}