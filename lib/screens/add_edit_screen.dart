// import 'package:flutter/material.dart';
// import 'package:notes_app/screens/home_screen.dart';
// import '../model/notes_model.dart';
// import '../services/database_helper.dart';

// class AddEditNoteScreen extends StatefulWidget {
//   final Note? note;
//   const AddEditNoteScreen({super.key, this.note});

//   @override
//   State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
// }

// class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
//   final _fromKey = GlobalKey<FormState>();
//   final _titleController = TextEditingController();
//   final _contentController = TextEditingController();
//   final DatabaseHelper _databaseHelper = DatabaseHelper();
//   Color _selectedColor = Colors.amber;
//   final List<Color> _colors = [
//     Colors.amber,
//     Color(0xFF50C878),
//     Colors.redAccent,
//     Colors.blueAccent,
//     Colors.indigo,
//     Colors.purpleAccent,
//     Colors.pinkAccent,
//   ];

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     if (widget.note != null) {
//       _titleController.text = widget.note!.title;
//       _contentController.text = widget.note!.content;
//       _selectedColor = Color(int.parse(widget.note!.color));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       resizeToAvoidBottomInset: true,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         title: Text(widget.note == null ? 'Add Note ' : 'Edit Note'),
//       ),
//       body: Form(
//         key: _fromKey,
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 TextFormField(
//                   controller: _titleController,
//                   decoration: InputDecoration(
//                     hintText: "Title",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),

//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return "Please enter a title ";
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 16),
//                 TextFormField(
//                   controller: _contentController,
//                   decoration: InputDecoration(
//                     hintText: "Content",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   maxLines: 10,

//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return "Please enter a content ";
//                     }
//                     return null;
//                   },
//                 ),
//                 Padding(
//                   padding: EdgeInsets.all(16),
//                   child: SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       children: _colors.map((color) {
//                         return GestureDetector(
//                           onTap: () => setState(() => _selectedColor = color),
//                           child: Container(
//                             height: 40,
//                             width: 40,
//                             margin: EdgeInsets.only(right: 8),
//                             decoration: BoxDecoration(
//                               color: color,
//                               shape: BoxShape.circle,
//                               border: Border.all(
//                                 color: _selectedColor == color
//                                     ? Colors.black45
//                                     : Colors.transparent,
//                                 width: 2,
//                               ),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//                 ),
//                 InkWell(
//                   onTap: () {
//                     _saveNote();
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => HomeScreen()),
//                     );
//                   },
//                   child: Container(
//                     margin: EdgeInsets.all(20),
//                     padding: EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Color(0xFF50C878),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Center(
//                       child: Text(
//                         "Save Note",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _saveNote() async {
//     if (_fromKey.currentState!.validate()) {
//       final note = Note(
//         id: widget.note?.id,
//         title: _titleController.text,
//         content: _contentController.text,
//         color: _selectedColor.value.toString(),
//         dateTime: DateTime.now().toString(),
//       );
//       if (widget.note == null) {
//         await _databaseHelper.insertNote(note);
//       } else {
//         await _databaseHelper.updateNote(note);
//       }
//     }
//   }
// }
import 'package:flutter/material.dart';
import '../model/notes_model.dart';
import '../services/database_helper.dart';

class AddEditNoteScreen extends StatefulWidget {
  final Note? note;
  const AddEditNoteScreen({super.key, this.note});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  Color _selectedColor = Colors.amber;

  final List<Color> _colors = [
    Colors.amber,
    const Color(0xFF50C878),
    Colors.redAccent,
    Colors.blueAccent,
    Colors.indigo,
    Colors.purpleAccent,
    Colors.pinkAccent,
  ];

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
      _selectedColor = Color(int.parse(widget.note!.color));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.note == null ? 'Add Note' : 'Edit Note',
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Field
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: "Title",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a title";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Content Field
              TextFormField(
                controller: _contentController,
                decoration: InputDecoration(
                  hintText: "Content",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(fontSize: 16),
                maxLines: 10,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter some content";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Color Picker
              const Text(
                "Pick a color:",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _colors.map((color) {
                    return GestureDetector(
                      onTap: () => setState(() => _selectedColor = color),
                      child: Container(
                        height: 50,
                        width: 50,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: color.withOpacity(0.4),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ],
                          border: Border.all(
                            color: _selectedColor == color
                                ? Colors.black
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 30),

              // Save Button
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF50C878),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 40,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  onPressed: () async {
                    await _saveNote();
                    Navigator.pop(context, true); // go back & refresh Home
                  },
                  child: const Text(
                    "Save Note",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveNote() async {
    if (_formKey.currentState!.validate()) {
      final note = Note(
        id: widget.note?.id,
        title: _titleController.text,
        content: _contentController.text,
        color: _selectedColor.value.toString(),
        dateTime: DateTime.now().toString(),
      );
      if (widget.note == null) {
        await _databaseHelper.insertNote(note);
      } else {
        await _databaseHelper.updateNote(note);
      }
    }
  }
}
