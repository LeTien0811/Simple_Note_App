import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_notes_app/provider/NoteProvider.dart';
import 'package:simple_notes_app/screen/Home_Screen.dart';
import 'package:simple_notes_app/screen/create_note_screen.dart';
import 'package:simple_notes_app/widgets/bottom_appbar.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => Noteprovider())],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StartApp(),
    );
  }
}

class StartApp extends StatefulWidget {
  const StartApp({super.key});

  @override
  State<StartApp> createState() => _StartAppState();
}

class _StartAppState extends State<StartApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      await Provider.of<Noteprovider>(context, listen: false).loadsNotes();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<Noteprovider>();

    void goCreateNote() {
      Navigator.push(context, MaterialPageRoute(builder: (context) => CreateNoteScreen(),));
    }

    if (!provider.isLoading) {
      return Scaffold(
        bottomNavigationBar: BottomAppbarWidget(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
        floatingActionButton: FloatingActionButton(
          onPressed: () {goCreateNote();},
          child: const Icon(Icons.add),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Center(child: HomeScreen(note: provider.notes)),
        ),
      );
    } else {
      return CircularProgressIndicator();
    }
  }
}
