class userModel{

  String password;


  userModel({required this.password});


  factory userModel.fromJson(Map<String, String> json){


    return userModel(
      password: json['password'] ?? "000"
    );
  }


  Map<String, String> toJson(){

    return {
      "password" : password
    };
  }



}