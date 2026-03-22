class MyUser {
  static const String usersCollection = "users";
  String Id;
  String name;
  String email;

  MyUser({required this.name , required this.email ,required this.Id});

  MyUser.fromFirestore(Map<String,dynamic> map):this(
      Id: map["Id"],
      name: map["Name"],
      email: map["Email"]
  );

   toFireStore(){
     return{
       "Id": Id,
       "Name": name,
       "Email":email,
     };
   }
}