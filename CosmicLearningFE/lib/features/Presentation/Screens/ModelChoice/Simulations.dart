// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
// ignore: avoid_web_libraries_in_flutter
import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/profileModel/UserIdentification.dart';

class ThreeDSimulations extends ConsumerStatefulWidget {
  final String modelPath;

  const ThreeDSimulations({super.key, required this.modelPath});

  @override
  ConsumerState<ThreeDSimulations> createState() => _ThreeDSimulationsState();
}

class _ThreeDSimulationsState extends ConsumerState<ThreeDSimulations> {

  static final Set<String> _registeredViews = {};

  String extractPlanetName() {
    return widget.modelPath
        .split('/')
        .last
        .replaceAll('.glb', '')
        .replaceAll('_model', '')
        .toLowerCase();
  }

  Widget _buildPlanetView() {
    final planetName = extractPlanetName();
    final uid        = Identification.uId?.toString() ?? '';
    final viewType   = 'planet-viewer-$planetName';

    if (!_registeredViews.contains(viewType)) {
      _registeredViews.add(viewType);
      ui_web.platformViewRegistry.registerViewFactory(
        viewType,
        (int viewId) => html.IFrameElement()
          ..src   = '/planet_viewer.html?planet=$planetName&uid=$uid'
          ..style.border = 'none'
          ..style.width  = '100%'
          ..style.height = '100%',
      );
    }

    return HtmlElementView(viewType: viewType);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _buildPlanetView(),
    );
  }
}
