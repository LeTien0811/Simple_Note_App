import 'package:flutter/material.dart';
import 'package:simple_notes_app/model/note_model.dart';
import 'package:simple_notes_app/screen/create_note_screen.dart';

class CardNoteWidget extends StatefulWidget {
  final NoteModel note;
  const CardNoteWidget({
    super.key,
    required this.note,
  });

  @override
  State<CardNoteWidget> createState() => _CardNoteWidgetState();
}

class _CardNoteWidgetState extends State<CardNoteWidget> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Color(0xffF7F6D4),
      child: InkWell(
        onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => CreateNoteScreen(note: widget.note,),));},
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              
              Text(
                widget.note.title,
                maxLines: 2,
                textAlign: TextAlign.left,
                overflow: TextOverflow.clip,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black
                ),
              ),
              SizedBox(height: 20,),
              Text(
                widget.note.content,
                maxLines: 10,
                textAlign: TextAlign.left,
                overflow: TextOverflow.clip,
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xff180E25)
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
