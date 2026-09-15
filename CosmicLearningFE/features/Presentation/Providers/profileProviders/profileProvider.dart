
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart';
import '../../../data/Controllers/ProfileController.dart';
import '../../../data/Repositories/profileRepo/profileRepo.dart';
import '../../../data/Services/ProfileService/profileservice.dart';
import '../../../data/models/profileModel/UserIdentification.dart';
import '../../../data/models/profileModel/profileData.dart';


final profileServiceProvider = Provider((ref) => ProfileService());
final profileRepositoryProvider = Provider((ref) =>
    profileRepo(ref.read(profileServiceProvider)));

final futureProfileProvider = FutureProvider<ProfileData>((ref) async {

  final profileRepository = ref.read(profileRepositoryProvider);
   return await profileRepository.getProfileData(Identification.uId);

});

final profileControllerProvider =
StateNotifierProvider<ProfileController, AsyncValue<void>>(
        (ref) => ProfileController(ref));






