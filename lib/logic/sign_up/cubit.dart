import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/logic/sign_up/state.dart';

class SignUpCubit extends Cubit<SignUpStates>{
  FirebaseAuth firebaseAuth;
  SignUpCubit(this.firebaseAuth): super(SignUpInitialState());

  Future  SignUp(String email, String pass)async{
    emit(SignUpLoadingState());
    try{
      await firebaseAuth.createUserWithEmailAndPassword(email: email, password: pass);
      emit(SignUpSuccessState());
    } catch(e){
      emit(SignUpErrorState(e.toString()));
    }


  }
}

