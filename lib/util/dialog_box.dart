import 'package:flutter/material.dart';
import 'package:todo_app/util/my_button.dart';
import 'package:todo_app/constants/app_colors.dart';

// ignore: must_be_immutable
class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancle;

  DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancle,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.background,
      content: Container(
        height: 120,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: "Add a new task",
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.splash,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MyButton(text: "Save", onPressed: onSave),

                const SizedBox(width: 8),

                MyButton(text: "Cancle", onPressed: onCancle),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
