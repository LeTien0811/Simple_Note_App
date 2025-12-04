import 'package:flutter/material.dart';
import 'package:simple_notes_app/model/note_model.dart';
import 'package:simple_notes_app/widgets/View_empty_note.dart';
import 'package:simple_notes_app/widgets/card_note_widget.dart';

class HomeScreen extends StatefulWidget {
  final List<NoteModel> note;
  const HomeScreen({super.key, this.note = const []});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    if (widget.note.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisExtent: 252,
            mainAxisSpacing: 10,
          ),
          itemCount: widget.note.length,
          itemBuilder: (context, index) {
            final noteItem = widget.note[index];
            if (!noteItem.isCompleted) {
              return CardNoteWidget(
                note: noteItem,
              );
            }
          },
        ),
      );
    } else {
      return ViewEmptyNote();
    }
  }
}
