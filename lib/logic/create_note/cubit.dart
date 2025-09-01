// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:note_app/data/note_model.dart';
// import 'package:note_app/logic/create_note/state.dart';
//
// class CreateNoteCubit extends Cubit<CreateNoteState>{
//   //pass initial state in super function
//   CreateNoteCubit():super(CreateNoteInitial());
//
//   //function to create note that takes the data from ui and ste it to firebase
// Future CreateNote(NoteModel note)async{
//
//   emit(CreateNoteLoading());
//   try{
//    await FirebaseFirestore.instance.collection("notes").add(note.toJson());
//     emit(CreateNoteSuccess());
//
//   }catch(e){//e object catches the error
//     emit(CreateNoteError(e.toString()));
//   }
// }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/data/note_model.dart';
import 'package:note_app/logic/create_note/state.dart';

class CreateNoteCubit extends Cubit<CreateNoteState> {
  CreateNoteCubit() : super(CreateNoteInitial());

  Future createNote(NoteModel note) async {
    emit(CreateNoteLoading());
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;

      if (uid == null) {
        emit(CreateNoteError("User not logged in"));
        return;
      }

      final noteData = note.toJson();
      noteData['uid'] = uid; // attach user id to the note

      await FirebaseFirestore.instance.collection("notes").add(noteData);

      emit(CreateNoteSuccess());
    } catch (e) {
      emit(CreateNoteError(e.toString()));
    }
  }
}
