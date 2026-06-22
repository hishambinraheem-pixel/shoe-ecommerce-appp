 import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:riverpod/legacy.dart';
import 'dart:io';

class Remoteconfiq {


  final FirebaseRemoteConfig remoteConfig=FirebaseRemoteConfig.instance;



  Future<void>initialise()async{
await remoteConfig.setConfigSettings(
  RemoteConfigSettings(
    fetchTimeout:  Duration(seconds: 10),
    minimumFetchInterval: Duration.zero,
  ),
);

    await remoteConfig.setDefaults({"dark_theme":false,});


    await remoteConfig.fetchAndActivate();

  }
  bool  get isDarkTheme{

    return remoteConfig.getBool("dark_theme");

  }
 }




 final themeprovider=StateProvider<bool>((ref){
  return false;
 });
final imageProvider =
    StateProvider<File?>((ref) => null);