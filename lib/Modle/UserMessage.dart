class UserMessage
{
  late String sandid;
  late String name;
  late String image;
  late String resaveid;
  late String imagelawyer;
  late String namelawyer;

  UserMessage({required this.sandid, required this.name, required this.image, required this.resaveid, required this.imagelawyer, required this.namelawyer});
    
  UserMessage.formjson(Map<String,dynamic>json)
  {
    sandid=json['sandid'];
    name=json['name'];
    image=json['image'];
    resaveid=json['resaveid'];
    imagelawyer=json['imagelawyer'];
    namelawyer=json['namelawyer'];
  }

}