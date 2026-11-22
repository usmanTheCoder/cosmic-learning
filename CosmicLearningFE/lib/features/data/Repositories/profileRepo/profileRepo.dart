
import 'package:cosmic_learning/features/data/models/profileModel/UserIdentification.dart';
import 'package:flutter/cupertino.dart';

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

  Future<XFile?> getImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) {
      debugPrint("No image selected");
      return null;
    }

    return image;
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

  Future<http.Response> getUpdateDataStatus(String name, String email) async {
    return await profileService.updateProfileData(name, email);
  }

  Future<http.Response> getUpdatePasswordStatus(String password) async {
    return await profileService.updatePassword(password);
  }

}
