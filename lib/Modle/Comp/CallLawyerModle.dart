class CallLawyer
{
 late String name;
 late String useruId;
 late String nameCall;
 late String dic;

 CallLawyer({required this.name,required this.nameCall,required this.useruId,required this.dic});
 CallLawyer.formjson(Map<String,dynamic>json)
 {
   name=json['name'];
   useruId=json['useruId'];
   nameCall=json['nameCall'];
   dic=json['dic'];
 }

 Map<String,dynamic>tomap()
 {
   return
     {
       "name":name,
       "useruId":useruId,
       "nameCall":nameCall,
       "dic":dic,
     };
 }
}
