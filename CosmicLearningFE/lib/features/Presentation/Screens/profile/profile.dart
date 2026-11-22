import 'dart:convert';
import 'package:animated_switcher_plus/animated_switcher_plus.dart';
import 'package:cosmic_learning/features/Presentation/Providers/profileProviders/profileProvider.dart';
import 'package:cosmic_learning/features/Presentation/Screens/DashBoard/MainWindow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/Controllers/ProfileController.dart';
import '../../../data/models/profileModel/UserIdentification.dart';

class UserProfilePage extends ConsumerStatefulWidget {
  @override
  UserProfileState createState() => UserProfileState();
}

class UserProfileState extends ConsumerState<UserProfilePage> {
  Map<dynamic, dynamic>? userData;
  Set<int> flippedIndexes = {};

  var choiceList = [
    "Update Photo",
    "Enter new Name",
    "Enter new Email",
    "Enter new Password"
  ];

  TextEditingController newName = TextEditingController();
  TextEditingController newEmail = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  String name = '';
  String email = '';

  late List<dynamic> fieldList = ["Choose Photo", newName, newEmail, newPassword];
  late int favorites;

  @override
  void dispose() {
    newName.dispose();
    newEmail.dispose();
    newPassword.dispose();
    super.dispose();
  }

  void _showResultDialog({
    required BuildContext context,
    required bool success,
    required String message,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: success
                      ? Colors.green.withOpacity(0.12)
                      : Colors.red.withOpacity(0.12),
                ),
                child: Icon(
                  success ? Icons.check_circle_rounded : Icons.error_rounded,
                  color: success ? Colors.green : Colors.red,
                  size: 48,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                success ? "Success" : "Error",
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: success ? Colors.green.shade700 : Colors.red.shade700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(fontSize: 15, color: Colors.black87),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    success ? Colors.green : Colors.red.shade600,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "OK",
                    style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _modernTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding:
        const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.deepPurple, width: 1.5),
        ),
      ),
    );
  }


  Widget textFields(
      TextEditingController fieldName,
      String text,
      int index,
      void Function(VoidCallback fn) setStateDialog,
      ) {
    return TextField(
      controller: fieldName,
      decoration: InputDecoration(
        hintText: text,
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          onPressed: () {
            setStateDialog(() {
              if (flippedIndexes.contains(index)) {
                flippedIndexes.remove(index);
              } else {
                flippedIndexes.add(index);
              }
            });
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
    );
  }

  Future<void> EditDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              elevation: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.deepPurple.shade500,
                      Colors.blueAccent.shade400,
                      Colors.black87,
                    ],
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Edit Profile",
                            style: GoogleFonts.inter(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          )
                        ],
                      ),

                      const SizedBox(height: 20),

                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.95),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Column(
                          children: [

                            _modernTextField(
                              controller: newName,
                              label: "Full Name",
                              icon: Icons.person_outline,
                            ),

                            const SizedBox(height: 18),

                            _modernTextField(
                              controller: newEmail,
                              label: "Email Address",
                              icon: Icons.email_outlined,
                            ),

                            const SizedBox(height: 18),

                            _modernTextField(
                              controller: newPassword,
                              label: "New Password",
                              icon: Icons.lock_outline,
                              isPassword: true,
                            ),

                            const SizedBox(height: 20),

                            SizedBox(
                              width: double.infinity,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Colors.deepPurple,
                                      Colors.blueAccent,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    final success =
                                    await ref.read(profileControllerProvider.notifier).uploadPhoto();

                                    _showResultDialog(
                                      context: context,
                                      success: success,
                                      message: success
                                          ? "Profile photo updated successfully."
                                          : "Unable to upload image.",
                                    );
                                  },
                                  icon: const Icon(Icons.photo_camera_outlined,
                                    color: Colors.white,
                                  size: 20,),
                                  label: const Text("Update Profile Photo",
                                  style: TextStyle(fontSize: 20,color: Colors.white),),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Colors.deepPurple,
                                Colors.blueAccent,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 12,
                                offset: Offset(0, 5),
                              )
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () async {
                              final controller = ref.read(profileControllerProvider.notifier);

                              bool anyUpdated = false;

                              if (newPassword.text.trim().isNotEmpty) {
                                final success =
                                await controller.updatePassword(newPassword.text.trim());

                                if (success) {
                                  newPassword.clear();
                                  anyUpdated = true;

                                  _showResultDialog(
                                    context: context,
                                    success: true,
                                    message: "Password updated successfully.",
                                  );
                                }
                              }

                              if (newName.text.trim().isNotEmpty ||
                                  newEmail.text.trim().isNotEmpty) {
                                final success = await controller.updateProfile(
                                  newName.text.trim(),
                                  newEmail.text.trim(),
                                );

                                if (success) {
                                  newName.clear();
                                  newEmail.clear();
                                  anyUpdated = true;

                                  _showResultDialog(
                                    context: context,
                                    success: true,
                                    message: "Profile updated successfully.",
                                  );
                                }
                              }

                              if (!anyUpdated) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("No changes detected.")),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding:
                              const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            child: const Text(
                              "Save Changes",
                              style: TextStyle(fontSize: 20, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ),
            );
          },
        );
      },
    );
  }

  Widget profileCard(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF4FC3F7), Color(0xFF7C4DFF)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(fontSize: 13, color: Colors.white54)),
              const SizedBox(height: 4),
              Text(value, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProfileData = ref.watch(futureProfileProvider);

    return userProfileData.when(
      data: (data) {
        userData = data.toJson();

        if (userData == null) {
          return const Scaffold(
            body: Center(child: Text("Profile not found")),
          );
        }

        name = userData!['name'] ?? '';
        email = userData!['email'] ?? '';

        return Scaffold(
          backgroundColor: const Color(0xFF0A0E1A),
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0A0E1A),
                  Color(0xFF1A0A2E),
                  Color(0xFF0D1B2A),
                ],
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back,
                                color: Colors.white, size: 30),
                            onPressed: () {
                              Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Dashboard()));
                            },
                          ),
                          Text(
                            "User Profile",
                            style: GoogleFonts.inter(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          TextButton(
                            onPressed: () => EditDialog(context),
                            child: Text(
                              "Edit",
                              style: GoogleFonts.inter(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.white,
                        backgroundImage: userData?['imageUrl'] != null
                            ? NetworkImage(
                          "http://localhost:8080/profile/image/${Identification.uId}?t=${DateTime.now().millisecondsSinceEpoch}",
                        )
                            : null,
                        child: userData?['imageUrl'] == null
                            ? const Icon(Icons.person, size: 40, color: Colors.grey)
                            : null,
                      ),
                      const SizedBox(height: 15),
                      Text(
                        userData!['name'],
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 31),
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.07),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Colors.white.withOpacity(0.12)),
                        ),
                        child: Column(
                          children: [
                            profileCard(
                                Icons.email, "Email", userData!['email'] ?? "error"),
                            GestureDetector(
                              onTap: () => context.push('/bookmarks'),
                              child: profileCard(
                                  Icons.bookmark,
                                  "Bookmarks",
                                  "${userData!['bookmarks'] ?? 0}"),
                            ),

                            GestureDetector(
                              onTap: () => context.push("/favorites"),
                              child: profileCard(
                                  Icons.favorite,
                                  "Favourites",
                                  "${userData!['favourites'] ?? 0}"),
                            ),
                            const SizedBox(height: 25),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      error: (error, stackTrace) => Scaffold(
        backgroundColor: const Color(0xFF0A0E1A),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0A0E1A),
                Color(0xFF1A0A2E),
                Color(0xFF0D1B2A),
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.person_off_outlined, size: 64, color: Colors.white54),
                const SizedBox(height: 20),
                const Text(
                  "Profile Unavailable",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Could not load your profile data.\nPlease try again.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => ref.invalidate(futureProfileProvider),
                  icon: const Icon(Icons.refresh),
                  label: const Text("Retry"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      loading: () => const Scaffold(
        backgroundColor: Color(0xFF0A0E1A),
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      ),
    );
  }
}