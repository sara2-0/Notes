import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:note_app/core/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:note_app/data/note_model.dart';
import 'package:note_app/logic/create_note/cubit.dart';
import 'package:note_app/logic/create_note/state.dart';
import 'package:note_app/presentation/screens/home_screen.dart';

class CreateNoteScreen extends StatefulWidget {
  CreateNoteScreen({super.key});

  @override
  State<CreateNoteScreen> createState() => _CreateNoteScreenState();
}

class _CreateNoteScreenState extends State<CreateNoteScreen> {
  TextEditingController headlineController= TextEditingController();
  TextEditingController desController=TextEditingController();
  XFile? selectedImage;
  Future selectImageGallery()async{
    ImagePicker picker =ImagePicker();
    final XFile? image= await picker.pickImage(source: ImageSource.gallery);
    if(image!=null){
      setState(() {
        selectedImage=image;
      });
    }
  }

  Future selectImageCamera()async{
    ImagePicker picker =ImagePicker();
    await picker.pickImage(source: ImageSource.camera);
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>CreateNoteCubit(),
      child: BlocConsumer<CreateNoteCubit,CreateNoteState>(
        listener: (context,state){
          if (state is CreateNoteSuccess){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("your note created successfully")));
            Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
          }else if(state is CreateNoteError){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Try again ${state.em}"))
            );
          }
        },
        builder:(context,state){
          return  Scaffold(
            backgroundColor: ColorsManager.lightPurple,
            appBar: AppBar(
              backgroundColor: ColorsManager.lightPurple,
              toolbarHeight: 100,
              elevation: 0,
              titleSpacing: 1.0,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Create note",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0) ,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Headline",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.w500
                      ),),
                    SizedBox(height: 16),
                    TextFormField(
                      controller: headlineController,
                      style: TextStyle(
                          color: Colors.black
                      ),
                      decoration: InputDecoration(
                          hintText: "Enter new address",
                          hintStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 16
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          //enabled border at the beginning: before use the form field
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Colors.transparent
                              )
                          ),
                          focusedBorder: OutlineInputBorder(
                            //focused border when use the form field
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Colors.transparent
                              )
                          ),
                          enabledBorder: OutlineInputBorder(
                            //focused border when use the form field
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Colors.transparent
                              )
                          )
                      ),
                    ),
                    SizedBox(height: 16),
                    Text("Description",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                          fontWeight: FontWeight.w500
                      ),),
                    SizedBox(height: 16),
                    Container(
                      height: 192,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: TextFormField(
                        controller: desController,
                        style: TextStyle(
                            color: Colors.black
                        ),
                        decoration: InputDecoration(
                            hintText: "Enter your description",
                            hintStyle: TextStyle(
                                color: Colors.black,
                                fontSize: 16
                            ),
                            filled: true,
                            fillColor: Colors.transparent,
                            //enabled border at the beginning: before use the form field
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Colors.transparent
                                )
                            ),
                            focusedBorder: OutlineInputBorder(
                              //focused border when use the form field
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Colors.transparent
                                )
                            ),
                            enabledBorder: OutlineInputBorder(
                              //focused border when use the form field
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Colors.transparent
                                )
                            )
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    if(selectedImage!=null)
                      Image.file(File(selectedImage!.path),height: 200,width: double.infinity,),
                    SizedBox(height: 16),
                    InkWell(
                      onTap: (){
                        selectImageGallery();

                      },
                      child: Center(
                        child: Container(
                          width: 612,
                          height: 48,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white
                          ),
                          child: Center(
                              child: Text("Select image",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16
                                  ))),
                        ),
                      ),
                    ),
                    SizedBox(height: 16,),
                    InkWell(
                      onTap: (){
                        context.read<CreateNoteCubit>().createNote(NoteModel(headline: headlineController.text
                            , description: desController.text, time: DateTime.now()));
                      },
                      child: Center(
                        child: Container(
                          width: 612,
                          height: 48,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white
                          ),
                          child: Center(
                              child: Text("Create Note",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16
                                  ))),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        } ,
      ),
    );
  }
}
