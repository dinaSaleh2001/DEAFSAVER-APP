import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart';

class FirebaseStorageHelper {
  static final storageRef = FirebaseStorage.instance.ref();

  static Future<String> uploadFile(String path,File file) async {
    final store = storageRef.child("$path/${basename(file.path)}");
    await store.putFile(file);
    return await store.getDownloadURL();
  }
  static Future<String> getDownloadUrl(String path) async {
    final store = storageRef.child(path);
    return await store.getDownloadURL();
  }
  static  deleteFile(String url) async {
    try{
      await FirebaseStorage.instance.refFromURL(url).delete();
    }catch(e){
      return;
    }
  }
 static Future<List<String>> getFiles() async {
   ListResult result =
    await FirebaseStorage.instance.ref().listAll();

    for (var ref in result.items) {
      print('Found file: $ref');
    }


    return result.items.map<String>((e)=>e.fullPath).toList();
  }
}
