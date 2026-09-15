
import 'dart:io';

import 'package:cosmic_learning/features/data/models/profileModel/UserIdentification.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../../Services/ProfileService/profileservice.dart';
import '../../models/profileModel/profileData.dart';


class profileRepo {


  ProfileService profileService;
  profileRepo(this.profileService);

  Future<ProfileData> getProfileData(int? id) async{
    
    return await profileService.loadUserData(id);

  }


  Future<File?> getImage() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image =
    await picker.pickImage(source: ImageSource.gallery);

    if (image == null) {
      print("No image selected");
      return null;
    }

    return File(image.path);
  }

  Future<StreamedResponse?> getImageUploadResponse() async {

    final file = await getImage();

    if (file == null) {
      debugPrint("No image selected");
      return null;
    }

    try {
      final response = await profileService.uploadPhoto(
        Identification.uId,
        file,
      );

      return response;
    } catch (e) {
      debugPrint("Upload failed: $e");
      rethrow;
    }
  }


  Future<http.Response>  getUpdateDataStatus(String name,String email) async {


    final response = await profileService.updateProfileData(name, email);


    return response;

  }

  Future<http.Response>  getUpdatePasswordStatus(String password) async {

    final response = await profileService.updatePassword(password);

    return response;

  }

}