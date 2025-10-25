  import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:intl/intl.dart';
import 'package:pardon_diary/main.dart';
import 'package:pardon_diary/note_app/note_editor_screen.dart';
import 'package:pardon_diary/note_app/note_search.dart';
import 'package:pardon_diary/note_app/note_service.dart';

import 'note.dart';

  class NoteListScreen extends StatelessWidget{
    const NoteListScreen({super.key, required this.noteService});

    final NoteService noteService;

    @override
    Widget build(BuildContext context) {
      return Scaffold(
          appBar: AppBar(
            title: Text("Notes"),
            actions: [
              IconButton(onPressed: (){
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => NoteSearch(noteService: noteService,)));
              }, icon: Icon(Icons.search)),
            ],
          ),
          floatingActionButton: FloatingActionButton(
              onPressed: (){
               Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => NoteEditorScreen(noteService: noteService,))
                );
              },
              shape: OvalBorder(),
              child: const Icon(Icons.add),
          ),
          body: StreamBuilder(
            stream: noteService.getAllNotes(),
            builder: (context,snapshot) {
              if(snapshot.connectionState == ConnectionState.waiting){
                return CircularProgressIndicator();
              }
              final List<Note> allNotes =
              snapshot.data!.results.map((n)=>n).toList();
              return GridView.custom(
                padding: EdgeInsets.all(16),
                gridDelegate: SliverQuiltedGridDelegate(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  repeatPattern: QuiltedGridRepeatPattern.same,
                  pattern: [
                    QuiltedGridTile(1, 1),
                    QuiltedGridTile(1, 1),
                    QuiltedGridTile(1, 2),
                  ],
                ),
                childrenDelegate: SliverChildBuilderDelegate(
                  childCount:  allNotes.length,
                      (context, index) => NoteCard(
                        note: allNotes[index],
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_)=> NoteEditorScreen(
                                note: allNotes[index],
                                noteService: noteService,
                              )));
                        },
                      ),
              ),
              );
            }
          ) );
    }
}

  class NoteCard extends StatelessWidget {
    const NoteCard({
      super.key,
      required this.note,
      required this.onTap,
    });

    final Note note;
    final VoidCallback onTap;

    @override
    Widget build(BuildContext context) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color(note.color),
          ),
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // အပေါ်နဲ့အောက် ခွဲ
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                note.title,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                DateFormat.yMMMd().format(note.created),
                style: const TextStyle(
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
