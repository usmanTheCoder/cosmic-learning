class ProfileData{


  String? UserName;
  String? Email;
  int? Bookmarks;
  String? ImgUrl;
  int? Favourites;


  ProfileData({required this.UserName,required this.Email,required this.Bookmarks,
  required this.Favourites, required this.ImgUrl});

  factory ProfileData.fromJson(Map<dynamic, dynamic> json) {
    return ProfileData(
      UserName: json['name'] ?? "Unknown",
      Email: json['email'] ?? "Not provided",
      Bookmarks: json['bookmarks'] ?? 0,
      Favourites: json['favourites'] ?? 0,
      ImgUrl: json['imageUrl'] ?? "",
    );
  }

 Map<dynamic, dynamic>  toJson(){

   return {
     "name" : UserName,
     "email" : Email,
     "bookmarks" : Bookmarks,
     "imageUrl" : ImgUrl,
     "favourites" : Favourites
   };

 }



}
