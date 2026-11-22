
import 'dart:convert';
import 'package:cosmic_learning/features/data/models/profileModel/UserIdentification.dart';
import 'package:cosmic_learning/features/data/models/userModel/userModel.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../../models/profileModel/profileData.dart';

class ProfileService{


  Future<ProfileData> loadUserData(int? id) async {
    final response =
    await http.get(Uri.parse("http://localhost:8080/profile/$id"));

    if (response.statusCode == 200) {
      return ProfileData.fromJson(
          jsonDecode(response.body) as Map<dynamic, dynamic>);
    } else {
      throw Exception("Could not load user data");
    }
  }

  Future<http.StreamedResponse> uploadPhoto(int? id, XFile file) async {

    var uri = Uri.parse('http://localhost:8080/profile/update/$id');
    var request = http.MultipartRequest('PUT', uri);

    final bytes = await file.readAsBytes();
    final multipartFile = http.MultipartFile.fromBytes(
      'imageUrl',
      bytes,
      filename: file.name,
    );

    request.files.add(multipartFile);
    return await request.send();
  }


  Future<http.Response> updateProfileData  (String Name,
      String Email) async {

        final response = await http.put(
            Uri.parse("http://localhost:8080/profile/updateData/${Identification.uId}"),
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
          Uri.parse("http://localhost:8080/updatePassword/${Identification.uId}"),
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



