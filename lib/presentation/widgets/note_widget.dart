import 'package:flutter/material.dart';
import 'package:note_app/core/colors_manager.dart';
import 'package:note_app/data/note_model.dart';

class NoteWidget extends StatelessWidget {
  const NoteWidget({super.key, required this.noteModel});
  final NoteModel noteModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: ColorsManager.lightPurple,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // headline
            Text(
              noteModel.headline,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 8),

            // description (auto-wrap, multiple lines)
            Text(
              noteModel.description,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),

            // time row
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "${noteModel.time.hour}:${noteModel.time.minute.toString().padLeft(2, '0')} "
                      "${noteModel.time.hour >= 12 ? "PM" : "AM"}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
