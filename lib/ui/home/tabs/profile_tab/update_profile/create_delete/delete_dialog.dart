import 'package:flutter/material.dart';
import 'package:movie_app/utils/app_colors.dart';

class DeleteDialog extends StatelessWidget {
  const DeleteDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.yelloColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(width: 1, color: AppColors.redColor),
      ),
      title: const Text("Delete Account"),
      content: const Text("Are you sure \nyou want to delete your account?"),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context, false);
          },
          child: const Text(
            "Cancel",
            style: TextStyle(color: AppColors.whiteColor, fontSize: 20),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context, true);
          },
          child: const Text(
            "Delete",
            style: TextStyle(color: AppColors.redColor, fontSize: 20),
          ),
        ),
      ],
    );
  }
}
