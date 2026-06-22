 class Authmodel{

   final String id;
   final String name;
   final String email;
   final String? password;
   final String createdate;


   Authmodel({required this.id,required this.name,required this.email, this.password,required this.createdate});




   factory Authmodel.fromMap(Map<String,dynamic>data){
     return Authmodel(id: data["id"], name: data["name"], email: data["email"], createdate: data["createdate"]);
   }


   Map<String,dynamic>toMap(){
    return {"id":id,"name":name,"email":email,"password":password,"createdate":createdate};
   }
 }