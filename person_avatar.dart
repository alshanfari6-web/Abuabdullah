import 'dart:io';

import 'package:flutter/material.dart';

class PersonAvatar extends StatelessWidget {
  final String path;
  final double radius;
  const PersonAvatar({super.key, required this.path, this.radius = 22});

  @override
  Widget build(BuildContext context) {
    if (path.isNotEmpty && File(path).existsSync()) {
      return CircleAvatar(radius: radius, backgroundImage: FileImage(File(path)));
    }
    return CircleAvatar(radius: radius, child: const Icon(Icons.person));
  }
}
