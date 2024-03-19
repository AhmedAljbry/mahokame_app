class CompModle
{
  late String  namecomp;
  late String  uIduser;
  late String  doccomp;
  late String  pernamecomp;
  late String  phonecomp;
  late String  addresscomp;
  late String  typecomp;
  late String  Datecomp;
  late String reason  ;
  // late Callcompmodle callcompmodle;
  // late InvitationModle invitationModle;


  CompModle({required this.namecomp, required this.phonecomp, required this.addresscomp, required this.typecomp,
    required this.Datecomp,required this.reason,required this.pernamecomp,required this.doccomp,
    required this.uIduser,
  });

  CompModle.formjson(Map<String,dynamic>json)
  {
    namecomp=json['namecomp'];
    uIduser=json['uIduser'];
    doccomp=json['doccomp'];
    phonecomp=json['phonecomp'];
    addresscomp=json['addresscomp'];
    typecomp=json['typecomp'];
    Datecomp=json['Datecomp'];
    reason=json['reason'];
  }
  Map<String,dynamic>tomap()
  {
    return
      {
      "namecomp":namecomp,
      "phonecomp":phonecomp,
      "addresscomp":addresscomp,
      "typecomp":typecomp,
      "Datecomp":Datecomp,
      "reason":reason,
      "uIduser":uIduser,
      "doccomp":doccomp,
    };
  }
}

class Callcompmodle
{
  late String disccomp;
  late String docccomp;

  Callcompmodle({required this.disccomp,required this.docccomp});

  Callcompmodle.formjson(Map<String,dynamic>json)
  {
    disccomp=json['disccomp'];
    docccomp=json['docccomp'];

  }
  Map<String,dynamic>tomap()
  {
    return
      {
        "disccomp":disccomp,
        "docccomp":docccomp,
      };
  }
}
class InvitationModle
{
  late String discInvi;
  late String FileInvi;
  late bool islawyerInvi;
  late String? namelawyerInvi;

  InvitationModle({this.namelawyerInvi,required this.discInvi,required this.FileInvi,required this.islawyerInvi});
  InvitationModle.formjson(Map<String,dynamic>json)
  {
    discInvi=json['discInvi'];
    FileInvi=json['FileInvi'];
    islawyerInvi=json['islawyerInvi'];
    namelawyerInvi=json['namelawyerInvi'];

  }
  Map<String,dynamic>tomap()
  {
    return
      {
        "discInvi":discInvi,
        "FileInvi":FileInvi,
        "islawyerInvi":islawyerInvi,
        "namelawyerInvi":namelawyerInvi??"لا يوجد محامي",
      };
  }

}