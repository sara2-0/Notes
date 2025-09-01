// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:note_app/data/note_model.dart';
// import 'package:note_app/logic/get_note/state.dart';
//
// class GetNoteCubit extends Cubit<GetNoteStates>{
//   GetNoteCubit(): super(GetNoteInitialState());
//    Future getNote() async{
//      emit(GetNoteLoadingState());
//      try{
//        final getData= await FirebaseFirestore.instance.collection("notes").get();
//        final notes = getData.docs.map((doc) => NoteModel.fromJson(doc.data())).toList();
//       emit(GetNoteSuccessState(notes));
//
//      }catch(e){
//        emit(GetNoteErrorState(e.toString()));
//      }
//    }
//
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/data/note_model.dart';
import 'package:note_app/logic/get_note/state.dart';

class GetNoteCubit extends Cubit<GetNoteStates> {
  GetNoteCubit() : super(GetNoteInitialState());

  Future getNote() async {
    emit(GetNoteLoadingState());
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;

      if (uid == null) {
        emit(GetNoteErrorState("User not logged in"));
        return;
      }

      final getData = await FirebaseFirestore.instance
          .collection("notes")
          .where("uid", isEqualTo: uid) // only notes for this user
          .get();

      final notes = getData.docs
          .map((doc) => NoteModel.fromJson(doc.data()))
          .toList();

      emit(GetNoteSuccessState(notes));
    } catch (e) {
      emit(GetNoteErrorState(e.toString()));
    }
  }
}
