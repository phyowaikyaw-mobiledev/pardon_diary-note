import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import 'note_app/note.dart';
import 'note_app/note_list_screen.dart';
import 'note_app/note_service.dart';



void main(){
  runApp(const NoteApp());
}

class NoteApp extends StatefulWidget {
  const NoteApp({super.key});

  @override
  State<NoteApp> createState() => _NoteAppState();
}

class _NoteAppState extends State<NoteApp> {
  late final Realm _realm;
  late final NoteService noteService;
  @override
  @override
  void initState() {

    super.initState();
    var config = Configuration.local([Note.schema]);
    _realm = Realm(config);
    noteService = NoteService(_realm);
  }

  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyNote',
      debugShowCheckedModeBanner: false,
      home: NoteListScreen(noteService: noteService,),
      theme: ThemeData.dark(),
    );
  }
}
