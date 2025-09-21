// // import 'package:flutter/material.dart';
// // import 'package:notes_app/screens/view_note_screen.dart';
// // import 'package:notes_app/services/database_helper.dart';

// // import '../model/notes_model.dart';
// // import 'add_edit_screen.dart';

// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }

// // class _HomeScreenState extends State<HomeScreen> {
// //   final DatabaseHelper _databaseHelper = DatabaseHelper();
// //   List<Note> _notes = [];
// //   final List<Color> _noteColors = [
// //     Colors.amber,
// //     Color(0xFF50C878),
// //     Colors.redAccent,
// //     Colors.blueAccent,
// //     Colors.indigo,
// //     Colors.purpleAccent,
// //     Colors.pinkAccent,
// //   ];
// //   @override
// //   void initState() {
// //     // TODO: implement initState
// //     super.initState();
// //     _LoadNotes();
// //   }

// //   Future<void> _LoadNotes() async {
// //     final notes = await _databaseHelper.getNotes();
// //     setState(() {
// //       _notes = notes;
// //     });
// //   }

// //   String _formatDateTime(String dateTime) {
// //     final DateTime dt = DateTime.parse(dateTime);
// //     final now = DateTime.now();
// //     if (dt.year == now.year && dt.month == now.month && dt.day == now.day) {
// //       return 'Today, ${dt.hour.toString().padLeft(2, '0')}: ${dt.minute.toString().padLeft(0, '0')}';
// //     }
// //     return '${dt.day}/${dt.month}/${dt.year},${dt.hour.toString().padLeft(2, '0')}: ${dt.minute.toString().padLeft(0, '0')}';
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         elevation: 0,
// //         backgroundColor: Colors.white,
// //         title: Text("My Notes"),
// //       ),
// //       body: GridView.builder(
// //         padding: EdgeInsets.all(16),
// //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //           crossAxisCount: 2,
// //           crossAxisSpacing: 16,
// //           mainAxisSpacing: 16,
// //         ),

// //         itemCount: _notes.length,
// //         itemBuilder: (context, index) {
// //           final note = _notes[index];
// //           final color = Color(int.parse(note.color));

// //           return GestureDetector(
// //             onTap: () async {
// //               await Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (context) => ViewNoteScreen(note: note),
// //                 ),
// //               );
// //               _LoadNotes();
// //             },
// //             child: Container(
// //               decoration: BoxDecoration(
// //                 color: color,
// //                 borderRadius: BorderRadius.circular(16),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: Colors.black.withOpacity(0.1),
// //                     blurRadius: 4,
// //                     offset: Offset(0, 2),
// //                   ),
// //                 ],
// //               ),
// //               padding: EdgeInsets.all(16),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     note.title,
// //                     style: TextStyle(
// //                       fontSize: 18,
// //                       fontWeight: FontWeight.bold,
// //                       color: Colors.white,
// //                     ),
// //                     maxLines: 1,
// //                     overflow: TextOverflow.ellipsis,
// //                   ),
// //                   SizedBox(height: 8),
// //                   Text(
// //                     note.content,
// //                     style: TextStyle(fontSize: 14, color: Colors.white70),
// //                     maxLines: 4,
// //                     overflow: TextOverflow.ellipsis,
// //                   ),
// //                   Spacer(),
// //                   Text(
// //                     _formatDateTime(note.dateTime),
// //                     style: TextStyle(
// //                       fontSize: 12,
// //                       color: Colors.white,
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () async {
// //           await Navigator.push(
// //             context,
// //             MaterialPageRoute(builder: (context) => AddEditNoteScreen()),
// //           );
// //           _LoadNotes();
// //         },
// //         backgroundColor: Color(0xFF50C878),
// //         foregroundColor: Colors.white,
// //         child: Icon(Icons.add),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:notes_app/screens/view_note_screen.dart';
// import 'package:notes_app/services/database_helper.dart';

// import '../model/notes_model.dart';
// import 'add_edit_screen.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final DatabaseHelper _databaseHelper = DatabaseHelper();
//   List<Note> _notes = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadNotes();
//   }

//   Future<void> _loadNotes() async {
//     final notes = await _databaseHelper.getNotes();
//     setState(() {
//       _notes = notes;
//     });
//   }

//   String _formatDateTime(String dateTime) {
//     final DateTime dt = DateTime.parse(dateTime);
//     final now = DateTime.now();
//     if (dt.year == now.year && dt.month == now.month && dt.day == now.day) {
//       return 'Today, ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
//     }
//     return '${dt.day}/${dt.month}/${dt.year}, ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: Row(
//           children: const [
//             Icon(Icons.note_alt, color: Color(0xFF50C878)),
//             SizedBox(width: 10),
//             Text(
//               "My Notes",
//               style: TextStyle(
//                 color: Colors.black87,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 24,
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: _notes.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: const [
//                   Icon(Icons.note_alt_outlined, size: 100, color: Colors.grey),
//                   SizedBox(height: 16),
//                   Text(
//                     "No notes yet, add one!",
//                     style: TextStyle(fontSize: 18, color: Colors.grey),
//                   ),
//                 ],
//               ),
//             )
//           : GridView.builder(
//               padding: const EdgeInsets.all(16),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//               ),
//               itemCount: _notes.length,
//               itemBuilder: (context, index) {
//                 final note = _notes[index];
//                 final color = Color(int.parse(note.color));

//                 return GestureDetector(
//                   onTap: () async {
//                     await Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => ViewNoteScreen(note: note),
//                       ),
//                     );
//                     _loadNotes();
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           color.withOpacity(0.9),
//                           color.withOpacity(0.7),
//                         ],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.15),
//                           blurRadius: 8,
//                           offset: const Offset(2, 4),
//                         ),
//                       ],
//                     ),
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           note.title,
//                           style: const TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           note.content,
//                           style: const TextStyle(
//                             fontSize: 14,
//                             color: Colors.white70,
//                           ),
//                           maxLines: 4,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         const Spacer(),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               _formatDateTime(note.dateTime),
//                               style: const TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const Icon(
//                               Icons.arrow_forward_ios,
//                               size: 14,
//                               color: Colors.white70,
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () async {
//           await Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const AddEditNoteScreen()),
//           );
//           _loadNotes();
//         },
//         backgroundColor: const Color(0xFF50C878),
//         icon: const Icon(Icons.add),
//         label: const Text("Add Note"),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:notes_app/screens/view_note_screen.dart';
import 'package:notes_app/services/database_helper.dart';

import '../model/notes_model.dart';
import 'add_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  List<Note> _notes = [];

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _loadNotes();

    // Animation for pulsing button
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadNotes() async {
    final notes = await _databaseHelper.getNotes();
    setState(() {
      _notes = notes;
    });
  }

  String _formatDateTime(String dateTime) {
    final DateTime dt = DateTime.parse(dateTime);
    final now = DateTime.now();
    if (dt.year == now.year && dt.month == now.month && dt.day == now.day) {
      return 'Today, ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    }
    return '${dt.day}/${dt.month}/${dt.year}, ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: const [
            Icon(Icons.note_alt, color: Color(0xFF50C878)),
            SizedBox(width: 10),
            Text(
              "My Notes",
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],
        ),
      ),
      body: _notes.isEmpty
          ? _buildEmptyPage(context)
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                final color = Color(int.parse(note.color));

                return GestureDetector(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ViewNoteScreen(note: note),
                      ),
                    );
                    _loadNotes();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          color.withOpacity(0.9),
                          color.withOpacity(0.7),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          note.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          note.content,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _formatDateTime(note.dateTime),
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 14,
                              color: Colors.white70,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: _notes.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddEditNoteScreen(),
                  ),
                );
                _loadNotes();
              },
              backgroundColor: const Color(0xFF50C878),
              icon: const Icon(Icons.add),
              label: const Text("Add Note"),
            ),
    );
  }

  /// Blank page when no notes exist
  Widget _buildEmptyPage(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.note_alt_outlined, size: 120, color: Colors.grey),
            const SizedBox(height: 20),
            const Text(
              "No Notes Yet",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Tap the button below to create your first note.",
              style: TextStyle(fontSize: 16, color: Colors.black45),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            /// Animated "Add Note" Button
            ScaleTransition(
              scale: _scaleAnimation,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF50C878),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 6,
                ),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddEditNoteScreen(),
                    ),
                  );
                  _loadNotes();
                },
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  "Add Note",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
