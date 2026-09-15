import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../gemini_provider.dart';

class AiIntegration extends StatefulWidget {
  const AiIntegration({super.key});
  @override
  State<AiIntegration> createState() => AiIntegrationState();
}

class AiIntegrationState extends State<AiIntegration> {
  final TextEditingController controller = TextEditingController();
  String aiResponse = '';
  bool isLoading = false;

  Future<void> askAI() async {
    final prompt = controller.text.trim();
    if (prompt.isEmpty) return;

    setState(() {
      isLoading = true;
      aiResponse = '';
    });

    try {
      final gemini = context.read<GeminiProvider>().model;
      final content = [Content.text(prompt)];
      final response = await gemini.generateContent(content);

      final responseText = response.text ?? "No response received.";

      await saveToDatabase(
        prompt: prompt,
        response: responseText,
      );

      setState(() {
        aiResponse = responseText;
      });
    } catch (e) {
      setState(() {
        aiResponse = "Error: ${e.toString()}";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }

    controller.clear();
  }

  Future<void> saveToDatabase({
    required String prompt,
    required String response,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final now = DateTime.now();

    try {
      await FirebaseFirestore.instance.collection('geminiHistory').add({
        'userId': user.uid,
        'heading': prompt,
        'prompt': prompt,
        'response': response,
        'createdAt': now,
      });
      print("History saved successfully!");
    } catch (e) {
      print("Error saving history: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Ask AI",
        style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: IconButton(onPressed: (){
          context.go('/dashboard');
        }, icon: Icon(Icons.arrow_back),color: Colors.white,),
        actions: [
          IconButton(
              onPressed: (){
            context.go('/historypage');
          }, icon: Icon(Icons.history,color: Colors.white,))
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.withOpacity(0.6),
              Colors.purple.withOpacity(0.4),
              Colors.black.withOpacity(0.5),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 115),
              Expanded(
                child: SingleChildScrollView(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : aiResponse.isEmpty
                      ? const Center(
                    child: Text(
                      "Ask something",
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white38),
                    ),
                  )
                      : Text(
                    aiResponse,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: "Type your question...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(
                      Icons.send_rounded,
                      color: Colors.blue,
                    ),
                    onPressed: isLoading ? null : askAI,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
