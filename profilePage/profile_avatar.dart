import 'dart:io';

import 'package:flutter/material.dart';
import 'package:home_app/profilePage/profile_storage.dart';

class ProfileAvatar extends StatefulWidget {
  final double radius;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? iconSize;

  const ProfileAvatar({
    super.key,
    this.radius = 20,
    this.backgroundColor,
    this.iconColor,
    this.iconSize,
  });

  @override
  State<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar> {
  File? _image;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    final profile = await ProfileStorage.load();
    if (mounted) {
      setState(() => _image = profile.image);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: widget.radius,
      backgroundColor: widget.backgroundColor ?? const Color(0xFF1E1E1E),
      backgroundImage: _image != null ? FileImage(_image!) : null,
      child: _image == null
          ? Icon(
              Icons.person,
              size: widget.iconSize ?? widget.radius,
              color: widget.iconColor ?? Colors.white54,
            )
          : null,
    );
  }
}
