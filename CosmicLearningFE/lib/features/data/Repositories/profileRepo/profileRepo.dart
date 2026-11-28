import '../../Services/ProfileService/profileservice.dart';
import '../../models/profileModel/profileData.dart';

class profileRepo {
  ProfileService profileService;
  profileRepo(this.profileService);

  Future<ProfileData> getProfileData(String? id) async {
    return await profileService.loadUserData(id);
  }

  Future<bool> getUpdateDataStatus(String name, String email) async {
    return await profileService.updateProfileData(name, email);
  }

  Future<bool> getUpdatePasswordStatus(String password) async {
    return await profileService.updatePassword(password);
  }
}
