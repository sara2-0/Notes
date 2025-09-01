import 'package:note_app/data/note_model.dart';

class GetNoteStates{}
class GetNoteInitialState extends GetNoteStates{}

class GetNoteLoadingState extends GetNoteStates{}

class GetNoteSuccessState extends GetNoteStates{
  //list to receive the notes in it
  List<NoteModel>noteModelData;
  GetNoteSuccessState(this.noteModelData);
}

class GetNoteErrorState extends GetNoteStates{
  final String em;
  GetNoteErrorState(this.em);

}