import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/core/colors_manager.dart';
import 'package:note_app/logic/get_note/cubit.dart';
import 'package:note_app/logic/get_note/state.dart';
import 'package:note_app/presentation/screens/login_screen.dart';
import 'package:note_app/presentation/widgets/note_widget.dart';
import 'package:note_app/presentation/screens/create_note_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:(context)=>GetNoteCubit()..getNote() ,
      child: Scaffold(
        backgroundColor: ColorsManager.lightPurple,
                appBar: AppBar(
          backgroundColor: ColorsManager.lightPurple,
         automaticallyImplyLeading: false,
          toolbarHeight: 120,
          titleSpacing: 24.0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "My Notes",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.red,),
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              BlocBuilder<GetNoteCubit,GetNoteStates>
                (builder: (context,state){
                  if (state is GetNoteLoadingState){
                    return Center(child: CircularProgressIndicator());
                  }else if(state is GetNoteSuccessState){
                    final notes= state.noteModelData;
                    if (notes.isEmpty) {
                  return const Center(
                    child: Text(
                      "No notes yet. Tap + to add one!",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  );
                }
                    return SizedBox(
                      height: 300,
                      child: ListView.builder(
                          itemCount: notes.length,
                          itemBuilder: (context,index){
                            final note=notes[index];
                            return  Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: NoteWidget(noteModel: note),
                            );
                          },),
                    );

                  }else if(state is GetNoteErrorState){
                    return Center(child: Text(state.em));
                  }else{ return SizedBox();}
              },
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.black,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>  CreateNoteScreen()),
            );
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),

    );
  }
}
