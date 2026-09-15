
import 'dart:convert';
import 'dart:io';
import 'package:cosmic_learning/features/data/models/profileModel/UserIdentification.dart';
import 'package:cosmic_learning/features/data/models/userModel/userModel.dart';
import 'package:http/http.dart' as http;
import '../../models/profileModel/profileData.dart';
import 'package:path/path.dart' as path;
class ProfileService{


  Future<ProfileData> loadUserData(int? id) async {
    final response =
    await http.get(Uri.parse("http://10.0.2.2:8080/profile/$id"));

    if (response.statusCode == 200) {
      return ProfileData.fromJson(
          jsonDecode(response.body) as Map<dynamic, dynamic>);
    } else {
      throw Exception("Could not load user data");
    }
  }

  Future<http.StreamedResponse> uploadPhoto(int? id, File file) async {

    var uri = Uri.parse('http://10.0.2.2:8080/profile/update/$id');

    var request = http.MultipartRequest('PUT', uri);

    var multipartFile = await http.MultipartFile.fromPath(
      'imageUrl',
      file.path,

    );

    request.files.add(multipartFile);

    var response = await request.send();

    return response;
  }


  Future<http.Response> updateProfileData  (String Name,
      String Email) async {

        final response = await http.put(
            Uri.parse("http://10.0.2.2:8080/profile/updateData/${Identification.uId}"),
            headers: <String, String>{

              'Content-Type' : 'application/json; charset=UTF-8',
            },
            body: jsonEncode(<String, dynamic>{

              "name" : Name,
              "email" : Email,

            })
        );
        return response;

    }

    Future<http.Response>   updatePassword(String password) async {

      final response = await http.put(
          Uri.parse("http://10.0.2.2:8080/updatePassword/${Identification.uId}"),
          headers: <String, String>{

            'Content-Type' : 'application/json; charset=UTF-8',
          },
          body: jsonEncode(
           userModel(
             password: password
           ).toJson()

          )
      );
      return response;

    }


  }



