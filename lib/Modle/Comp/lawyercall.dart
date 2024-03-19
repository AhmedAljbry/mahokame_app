class LawyerCallModle
{
 late final String name;
 late final String uId;

  LawyerCallModle({required this.uId, required this.name});


  String getcall()
  {
    return this.name;

  }
 String setCall(
 {
   required String name,
   required String uId,
})
  {
    name=this.name;
    return name;
  }
}