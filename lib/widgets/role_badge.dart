import 'package:flutter/material.dart';
import '../utils/constants.dart';

class RoleBadge extends StatelessWidget {
  final String role;

  const RoleBadge({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    String displayText;

    switch (role) {
      case AppConstants.roleAdmin:
        backgroundColor = const Color(AppConstants.colorAdmin);
        displayText = 'ADMIN';
        break;
      case AppConstants.roleViewer:
        backgroundColor = const Color(AppConstants.colorViewer);
        displayText = 'VIEWER';
        break;
      case AppConstants.roleAdminManageUsers:
        backgroundColor = const Color(AppConstants.colorAdminManageUsers);
        displayText = 'ADMIN MANAGE USERS';
        break;
      default:
        backgroundColor = Colors.grey;
        displayText = role.toUpperCase();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        displayText,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
