import 'package:flutter/material.dart';

class ViewEmptyNote extends StatelessWidget {
  const ViewEmptyNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Image.asset('assets/images/empty_notes_image.png',
      width: 240, height: 240,),
          SizedBox(height: 50,),
          Text(
            'Start Your Journey',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 29
            ),
          ),
          SizedBox(height: 20,),
          Text(
            'Every big step start with small step.',
            style: TextStyle(
              color: Color(0xff827D89),
              fontSize: 17
            ),
          ),
          Text(
            'Notes your first idea and start',
            style: TextStyle(
              color: Color(0xff827D89),
              fontSize: 17
            ),
          ),
          Text(
            'your journey!',
            style: TextStyle(
              color: Color(0xff827D89),
              fontSize: 17,
            ),
          ),
        ],
      )
    );
  }
}