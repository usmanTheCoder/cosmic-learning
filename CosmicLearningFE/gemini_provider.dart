import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiProvider with ChangeNotifier {
  late final GenerativeModel model;

  GeminiProvider(String apiKey) {
    model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: apiKey,
    );
  }
}
