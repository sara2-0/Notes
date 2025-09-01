class CreateNoteState{}

class CreateNoteInitial extends CreateNoteState{}

class CreateNoteSuccess extends CreateNoteState{}

class CreateNoteLoading extends CreateNoteState{}

class CreateNoteError extends CreateNoteState{
  final String em;
  CreateNoteError(this.em);
}
