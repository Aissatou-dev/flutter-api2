import 'dart:convert';

import 'package:http/http.dart' as http;


abstract class ApiService {
  static const String _barUrl ='https://retoolapi.dev/fbQm1U/data';
  
  static Future<List<Map<String, dynamic>>> fetchAllUsers() async{
    try{
      final response = await http.get(Uri.parse(_barUrl));
      if(response.statusCode ==200){
        final dynamic data = jsonDecode(response.body);
        final contenuARenvoyer = List<Map<String, dynamic>>.from(data);
        return contenuARenvoyer;
      }else{
        final code = response.statusCode;
        final raison = response.reasonPhrase;
        throw Exception('Erreur de chargement: $code, $raison');
      }
      //pour voir les details de l'erreur stackTrace
    }catch(e, stackTrace){
       print('une erreur s\'est produit: $e,$stackTrace');
       rethrow;//permet de capter l'erreur a l'androit precis
    }
  }
}