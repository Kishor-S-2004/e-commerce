import 'package:product_webapp/core/error/exception.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDatasource {
  Future<String> signUpwithEmail({
    required String email,
    required String password,
    required String confirmPassword
  });

    Future<String> signInwithEmail({
    required String email,
    required String password
  });

  String? getCurrentUserId();

  Future<void> signOut();
}


class AuthRemoteDatasourceImpl implements AuthRemoteDatasource{
  final SupabaseClient supabaseClient;

  AuthRemoteDatasourceImpl(this.supabaseClient);
  
  @override
  Future<String> signInwithEmail({required String email, required String password}) async{
   try{
    final response = await supabaseClient.auth.signInWithPassword(password: password,email: email);
    if(response.user == null){
        throw ServerException('User is null');
      }
    return response.user!.id;
   }catch(e){
    throw ServerException(e.toString());
   }
  }

  @override
  String? getCurrentUserId() => supabaseClient.auth.currentUser?.id;

  @override
  Future<void> signOut() async {
    try {
      await supabaseClient.auth.signOut();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<String> signUpwithEmail({required String confirmPassword, required String email, required String password}) async{
    try{
      final response = await supabaseClient.auth.signUp(password: password,email: email,);
      if(response.user == null){
        throw ServerException('User is null');
      }
      return response.user!.id;
    }catch(e){
      throw ServerException(e.toString());
    }
  }
}