  import 'package:flutter/material.dart';
import 'package:pardon_diary/main.dart';
import 'package:pardon_diary/note_app/note_list_screen.dart';
import 'package:pardon_diary/note_app/note_service.dart';

import 'note.dart';
import 'note_editor_screen.dart';

  class NoteSearch extends StatefulWidget {
    const NoteSearch({super.key, required this.noteService});
    final NoteService noteService;


    @override
    State<NoteSearch> createState() => _NoteSearchState();
  }

  class _NoteSearchState extends State<NoteSearch> {

    List<Note> _noteList = [];
    late final TextEditingController _controller;
    late FocusNode _focusNode;

    @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode()..requestFocus();
  }

    @override
    void dispose (){
      _controller.dispose();
      _focusNode.dispose();
      super.dispose();
    }

    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: TextField(
            controller: _controller,
            focusNode: _focusNode,
          decoration: InputDecoration(
            hintText: "search",
            hintStyle: TextStyle(
              color: Colors.grey.shade600,
            ),
            isDense: true,
            filled: true,
            fillColor: Colors.grey.shade900,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            suffixIcon: IconButton(onPressed: (){
              _controller.clear();
            },
                icon: Icon(Icons.close))
          ),
            onEditingComplete: (){
              setState(() {
                _noteList.clear();
                _noteList.addAll( widget.noteService.searchNote(_controller.text.trim()));
              });

            },
          ),
        ),
        body: _noteList.isEmpty
            ? Center(child: Text("No result found"))
            : ListView.separated(
          padding: EdgeInsets.all(16),
          itemCount: _noteList.length,
          itemBuilder: (context, index) => NoteCard(
            note: _noteList[index],
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => NoteEditorScreen(
                    note: _noteList[index],
                    noteService: widget.noteService,
                  ),
                ),
              );
            },
          ),
          separatorBuilder: (context, index) => SizedBox(height: 16),
        ),

      );
    }
  }
