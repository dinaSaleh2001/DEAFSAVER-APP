///////////// notifcations////////////
/*import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:grad/core/firebase/firebase_storage_helper.dart';

class SelectVoice extends StatefulWidget {
  const SelectVoice({Key? key}) : super(key: key);

  @override
  _SelectVoiceState createState() => _SelectVoiceState();
}

class _SelectVoiceState extends State<SelectVoice> {
  File? _file;
  final _player = AudioPlayer();
  bool _loading = true;
  String _predictedClass = '';

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    _initializeNotifications();
    _getFile();
  }

  void _initializeNotifications() {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);
    flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  Future<void> _showNotification(String message) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails('your_channel_id', 'your_channel_name',
            importance: Importance.max,
            priority: Priority.high,
            ticker: 'ticker');
    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
      0,
      'Predict Sound',
      message,
      platformChannelSpecifics,
      payload: 'item x',
    );
  }

  Future<void> _initAudio() async {
    final file = _file;
    if (file != null) {
      await _player.setAudioSource(AudioSource.file(file.path));
    }
  }

  _getFile() async {
    try {
      final files = await FirebaseStorageHelper.getFiles();
      final url = await FirebaseStorageHelper.getDownloadUrl(files[0]);
      _file = await _downloadFile(url, files[0]);
      _initAudio();
      _sendFileToAPI();
    } catch (e) {
      print(e);
    }
    _loading = false;
    setState(() {});
  }

  static var httpClient = HttpClient();

  Future<File> _downloadFile(String url, String filename) async {
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    var bytes = await consolidateHttpClientResponseBytes(response);
    String dir = (await getApplicationDocumentsDirectory()).path;
    File file = File('$dir/$filename');
    await file.writeAsBytes(bytes);
    return file;
  }

  Future<void> _sendFileToAPI() async {
    if (_file == null) return;

    var request = http.MultipartRequest(
        'POST', Uri.parse('http://209.38.208.43:3000/predict'));
    request.files.add(await http.MultipartFile.fromPath('file', _file!.path));

    try {
      var response = await request.send();
      if (response.statusCode == 200) {
        var responseBody = await response.stream.bytesToString();
        var jsonResponse = json.decode(responseBody);
        print(
            'Response Body: $responseBody'); // Print the full response body for debugging
        String predictedClass = jsonResponse['predicted_class'] ?? 'Unknown';
        setState(() {
          _predictedClass = predictedClass;
        });
        _showNotification(predictedClass);
      } else {
        var responseBody = await response.stream.bytesToString();
        print(
            'Failed response: $responseBody'); // Print the full failed response for debugging
        setState(() {
          _predictedClass = 'Failed to upload file: ${response.statusCode}';
        });
        _showNotification('Failed to upload file: ${response.statusCode}');
      }
    } catch (e) {
      setState(() {
        _predictedClass = 'Error: $e';
      });
      _showNotification('Error: $e');
    }
  }

  @override
  void dispose() {
    super.dispose();
    _player.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                CustomAppBar(text: 'ClassIfication', colorText: kPrimaryColor),
                /* StreamBuilder<PlayerState>(
                  stream: _player.playerStateStream,
                  builder: (context, snapshot) {
                    final playerState = snapshot.data;
                    final processingState = playerState?.processingState;
                    final playing = playerState?.playing;
                    if (processingState == ProcessingState.loading ||
                        processingState == ProcessingState.buffering) {
                      return Container(
                        margin: const EdgeInsets.all(8.0),
                        width: 64.0,
                        height: 64.0,
                        child: const CircularProgressIndicator(),
                      );
                    } else if (playing != true) {
                      return IconButton(
                        icon: const Icon(Icons.play_arrow),
                        iconSize: 64.0,
                        onPressed: _player.play,
                      );
                    } else if (processingState != ProcessingState.completed) {
                      return IconButton(
                        icon: const Icon(Icons.pause),
                        iconSize: 64.0,
                        onPressed: _player.pause,
                      );
                    } else {
                      return IconButton(
                        icon: const Icon(Icons.replay),
                        iconSize: 64.0,
                        onPressed: () => _player.seek(Duration.zero),
                      );
                    }
                  },
                ),
                StreamBuilder<Duration?>(
                  stream: _player.durationStream,
                  builder: (context, snapshot) {
                    final duration = snapshot.data ?? Duration.zero;
                    return StreamBuilder<Duration>(
                      stream: _player.positionStream,
                      builder: (context, snapshot) {
                        var position = snapshot.data ?? Duration.zero;
                        if (position > duration) {
                          position = duration;
                        }
                        return Slider(
                          min: 0.0,
                          max: duration.inMilliseconds.toDouble(),
                          value: position.inMilliseconds.toDouble(),
                          onChanged: (value) {
                            _player.seek(Duration(milliseconds: value.round()));
                          },
                        );
                      },
                    );
                  },
                ),
               */
                SizedBox(height: 150),
                Text(
                  'Predicted Sound:',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryColor),
                ),
                Text(
                  _predictedClass,
                  style: TextStyle(fontSize: 24, color: kPrimaryColor),
                ),
              ],
            ),
    );
  }
}
*/
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:grad/core/firebase/firebase_storage_helper.dart';

class SelectVoice extends StatefulWidget {
  const SelectVoice({Key? key}) : super(key: key);

  @override
  _SelectVoiceState createState() => _SelectVoiceState();
}

class _SelectVoiceState extends State<SelectVoice> {
  File? _file;
  final _player = AudioPlayer();
  bool _loading = true;
  String _predictedClass = '';
  bool _isLoadingResponse =
  false; // New variable to indicate if response is loading

  @override
  void initState() {
    super.initState();
    _getFile();
  }

  Future<void> _initAudio() async {
    final file = _file;
    if (file != null) {
      await _player.setAudioSource(AudioSource.file(file.path));
    }
  }

  _getFile() async {
    try {
      final files = await FirebaseStorageHelper.getFiles();
      print(files[0]);
      final url = await FirebaseStorageHelper.getDownloadUrl(files[0]);
      _file = await _downloadFile(url, files[0]);
      _initAudio();
      _sendFileToAPI();
    } catch (e) {
      print(e);
    }
    _loading = false;
    setState(() {});
  }

  static var httpClient = HttpClient();

  Future<File> _downloadFile(String url, String filename) async {
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    var bytes = await consolidateHttpClientResponseBytes(response);
    String dir = (await getApplicationDocumentsDirectory()).path;
    File file = File('$dir/$filename');
    await file.writeAsBytes(bytes);
    return file;
  }

  Future<void> _sendFileToAPI() async {
    if (_file == null) return;

    setState(() {
      _isLoadingResponse = true; // Start showing loading indicator
    });

    var request = http.MultipartRequest(
        'POST', Uri.parse('http://209.38.208.43:3000/predict'));
    request.files.add(await http.MultipartFile.fromPath('file', _file!.path));

    try {
      var response = await request.send();
      if (response.statusCode == 200) {
        var responseBody = await response.stream.bytesToString();
        var jsonResponse = json.decode(responseBody);
        print(
            'Response Body: $responseBody'); // Print the full response body for debugging
        String predictedClass = jsonResponse['predicted_class'] ?? 'Unknown';
        setState(() {
          _predictedClass = predictedClass;
        });
      } else {
        var responseBody = await response.stream.bytesToString();
        print(
            'Failed response: $responseBody'); // Print the full failed response for debugging
        setState(() {
          _predictedClass = 'Failed to upload file: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _predictedClass = 'Error: $e';
      });
    }

    setState(() {
      _isLoadingResponse = false; // Stop showing loading indicator
    });
  }

  @override
  void dispose() {
    super.dispose();
    _player.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          const CustomAppBar(text: 'Classification', colorText: kPrimaryColor),
          const SizedBox(height: 150),
          const Text(
            'Predicted Sound:',
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor),
          ),
          _isLoadingResponse
              ? const CircularProgressIndicator() // Show loading indicator while waiting for response
              : Column(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      StreamBuilder<PlayerState>(
                        stream: _player.playerStateStream,
                        builder: (context, snapshot) {
                          final playerState = snapshot.data;
                          final processingState = playerState?.processingState;
                          final playing = playerState?.playing;
                          if (processingState == ProcessingState.loading || processingState == ProcessingState.buffering) {
                            return Container(
                              margin: const EdgeInsets.all(8.0),
                              width: 64.0,
                              height: 64.0,
                              child: const CircularProgressIndicator(),
                            );
                          } else if (playing != true) {
                            return IconButton(
                              icon: const Icon(Icons.play_arrow),
                              iconSize: 64.0,
                              onPressed: _player.play,
                            );
                          } else if (processingState != ProcessingState.completed) {
                            return IconButton(
                              icon: const Icon(Icons.pause),
                              iconSize: 64.0,
                              onPressed: _player.pause,
                            );
                          } else {
                            return IconButton(
                              icon: const Icon(Icons.replay),
                              iconSize: 64.0,
                              onPressed: () => _player.seek(Duration.zero),
                            );
                          }
                        },
                      ),
                      StreamBuilder<Duration?>(
                        stream: _player.durationStream,
                        builder: (context, snapshot) {
                          final duration = snapshot.data ?? Duration.zero;
                          return StreamBuilder<Duration>(
                            stream: _player.positionStream,
                            builder: (context, snapshot) {
                              var position = snapshot.data ?? Duration.zero;
                              if (position > duration) {
                                position = duration;
                              }
                              return Slider(
                                min: 0.0,
                                max: duration.inMilliseconds.toDouble(),
                                value: position.inMilliseconds.toDouble(),
                                onChanged: (value) {
                                  _player.seek(Duration(milliseconds: value.round()));
                                },
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                  Text(
                              _predictedClass,
                              style: const TextStyle(fontSize: 24, color: kPrimaryColor),
                            ),
                ],
              ),
        ],
      ),
    );
  }
}

// import 'dart:io';
//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_downloader/flutter_downloader.dart';
// import 'package:go_router/go_router.dart';
// import 'package:grad/core/firebase/firebase_storage_helper.dart';
// import 'package:grad/core/widget/custom_navbar.dart';
// import 'package:grad/deaf/Category/check_box.dart';
// import 'package:grad/deaf/feauter/profile/views/edit_profile.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
//
// class SelectVoice extends StatefulWidget {
//   const SelectVoice({super.key});
//
//   @override
//   State<SelectVoice> createState() => _SelectVoiceState();
// }
//
// class _SelectVoiceState extends State<SelectVoice> {
//   File? _file;
//   final _player = AudioPlayer();
// bool _loading=true;
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     _getFile();
//   }
//
//   Future<void> _initAudio() async {
//     final file = _file;
//     if (file != null) {
//       await _player.setAudioSource(AudioSource.file(file.path));
//     }
//     // _player.play();
//   }
//
//
//
//   _getFile() async {
//    try {
//       final files = await FirebaseStorageHelper.getFiles();
//       final url = await FirebaseStorageHelper.getDownloadUrl(files[0]);
//
//       _file = await _downloadFile(url, files[0]);
//
//       print(_file?.path);
//
//       _initAudio();
//
//       ///Use Classification Api
//
//     }
//     catch(e){
//      print(e);
//    }
//    _loading=false;
//    setState(() {
//
//    });
//   }
//
//   static var httpClient = HttpClient();
//
//   Future<File> _downloadFile(String url, String filename) async {
//     var request = await httpClient.getUrl(Uri.parse(url));
//     var response = await request.close();
//     var bytes = await consolidateHttpClientResponseBytes(response);
//     String dir = (await getApplicationDocumentsDirectory()).path;
//     File file = File('$dir/$filename');
//     await file.writeAsBytes(bytes);
//     return file;
//   }
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//     _player.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           toolbarHeight: 180,
//           backgroundColor: const Color(0xff0E0338),
//           title: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Padding(
//                 padding: EdgeInsets.only(right: 16),
//                 child: Text(
//                   'Profile',
//                   style: TextStyle(
//                       color: Colors.white, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 16),
//                 child: Row(
//                   children: [
//                     const CircleAvatar(
//                       radius: 50,
//                       backgroundImage: AssetImage(
//                           'assets/images/idea_main_pop-up-birthday-card.jpg'),
//                     ),
//                     const Padding(
//                       padding: EdgeInsets.only(left: 32),
//                       child: Column(
//                         children: [
//                           Text(
//                             'Hello',
//                             style:
//                             TextStyle(color: Colors.white, fontSize: 18),
//                           ),
//                           Text(
//                             'Dog jack',
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(
//                       width: 70,
//                     ),
//                     IconButton(
//                         onPressed: () {
//                           //EnterProfile
//                           GoRouter.of(context).push(EnterProfileView.path);
//                         },
//                         icon: const Icon(
//                           Icons.edit_square,
//                           size: 32,
//                           color: Color(0xff710397),
//                         ))
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       body:  _loading?const Center(child: CircularProgressIndicator()):
//       Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: <Widget>[
//             StreamBuilder<PlayerState>(
//               stream: _player.playerStateStream,
//               builder: (context, snapshot) {
//                 final playerState = snapshot.data;
//                 final processingState = playerState?.processingState;
//                 final playing = playerState?.playing;
//                 if (processingState == ProcessingState.loading || processingState == ProcessingState.buffering) {
//                   return Container(
//                     margin: const EdgeInsets.all(8.0),
//                     width: 64.0,
//                     height: 64.0,
//                     child: const CircularProgressIndicator(),
//                   );
//                 } else if (playing != true) {
//                   return IconButton(
//                     icon: const Icon(Icons.play_arrow),
//                     iconSize: 64.0,
//                     onPressed: _player.play,
//                   );
//                 } else if (processingState != ProcessingState.completed) {
//                   return IconButton(
//                     icon: const Icon(Icons.pause),
//                     iconSize: 64.0,
//                     onPressed: _player.pause,
//                   );
//                 } else {
//                   return IconButton(
//                     icon: const Icon(Icons.replay),
//                     iconSize: 64.0,
//                     onPressed: () => _player.seek(Duration.zero),
//                   );
//                 }
//               },
//             ),
//             StreamBuilder<Duration?>(
//               stream: _player.durationStream,
//               builder: (context, snapshot) {
//                 final duration = snapshot.data ?? Duration.zero;
//                 return StreamBuilder<Duration>(
//                   stream: _player.positionStream,
//                   builder: (context, snapshot) {
//                     var position = snapshot.data ?? Duration.zero;
//                     if (position > duration) {
//                       position = duration;
//                     }
//                     return Slider(
//                       min: 0.0,
//                       max: duration.inMilliseconds.toDouble(),
//                       value: position.inMilliseconds.toDouble(),
//                       onChanged: (value) {
//                         _player.seek(Duration(milliseconds: value.round()));
//                       },
//                     );
//                   },
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//       // Scaffold(
//       //   backgroundColor: Colors.white,
//       //   appBar: AppBar(
//       //     toolbarHeight: 180,
//       //     backgroundColor: const Color(0xff0E0338),
//       //     title: Column(
//       //       crossAxisAlignment: CrossAxisAlignment.start,
//       //       children: [
//       //         const Padding(
//       //           padding: EdgeInsets.only(right: 16),
//       //           child: Text(
//       //             'Profile',
//       //             style: TextStyle(
//       //                 color: Colors.white, fontWeight: FontWeight.bold),
//       //           ),
//       //         ),
//       //         Padding(
//       //           padding: const EdgeInsets.only(top: 16),
//       //           child: Row(
//       //             children: [
//       //               const CircleAvatar(
//       //                 radius: 50,
//       //                 backgroundImage: AssetImage(
//       //                     'assets/images/idea_main_pop-up-birthday-card.jpg'),
//       //               ),
//       //               const Padding(
//       //                 padding: EdgeInsets.only(left: 32),
//       //                 child: Column(
//       //                   children: [
//       //                     Text(
//       //                       'Hello',
//       //                       style:
//       //                       TextStyle(color: Colors.white, fontSize: 18),
//       //                     ),
//       //                     Text(
//       //                       'Dog jack',
//       //                       style: TextStyle(
//       //                           color: Colors.white,
//       //                           fontSize: 15,
//       //                           fontWeight: FontWeight.bold),
//       //                     ),
//       //                   ],
//       //                 ),
//       //               ),
//       //               const SizedBox(
//       //                 width: 70,
//       //               ),
//       //               IconButton(
//       //                   onPressed: () {
//       //                     //EnterProfile
//       //                     GoRouter.of(context).push(EnterProfileView.path);
//       //                   },
//       //                   icon: const Icon(
//       //                     Icons.edit_square,
//       //                     size: 32,
//       //                     color: Color(0xff710397),
//       //                   ))
//       //             ],
//       //           ),
//       //         ),
//       //       ],
//       //     ),
//       //   ),
//       //   body: Stack(
//       //     children: [
//       //       SingleChildScrollView(
//       //         child: Column(
//       //           children: [
//       //             Row(
//       //               children: [
//       //                 Column(
//       //                   children: [
//       //                     Container(
//       //                       margin: const EdgeInsets.all(32),
//       //                       decoration: BoxDecoration(
//       //                           borderRadius: BorderRadius.circular(8),
//       //                           border: Border.all()),
//       //                       child: IconButton(
//       //                         onPressed: () {},
//       //                         icon: const Icon(
//       //                           Icons.dark_mode_outlined,
//       //                           size: 30,
//       //                         ),
//       //                       ),
//       //                     ),
//       //                     const Text(
//       //                       'Dark mode',
//       //                     )
//       //                   ],
//       //                 ),
//       //                 Column(
//       //                   children: [
//       //                     Container(
//       //                       margin: const EdgeInsets.all(32),
//       //                       decoration: BoxDecoration(
//       //                           borderRadius: BorderRadius.circular(8),
//       //                           border: Border.all()),
//       //                       child: IconButton(
//       //                         onPressed: () {},
//       //                         icon: const Icon(
//       //                           Icons.edit_square,
//       //                           size: 30,
//       //                         ),
//       //                       ),
//       //                     ),
//       //                     const Text(
//       //                       'Profile edit',
//       //                     )
//       //                   ],
//       //                 ),
//       //                 Column(
//       //                   children: [
//       //                     Container(
//       //                       margin: const EdgeInsets.all(32),
//       //                       decoration: BoxDecoration(
//       //                           borderRadius: BorderRadius.circular(8),
//       //                           border: Border.all()),
//       //                       child: IconButton(
//       //                         onPressed: () {},
//       //                         icon: const Icon(
//       //                           Icons.select_all_outlined,
//       //                           size: 30,
//       //                         ),
//       //                       ),
//       //                     ),
//       //                     const Text(
//       //                       'Select voices',
//       //                     )
//       //                   ],
//       //                 )
//       //               ],
//       //             ),
//       //             const Divider(
//       //               color: Colors.grey,
//       //               thickness: 6,
//       //             ),
//       //             const Text(
//       //               'Select voice you want to hear',
//       //               style: TextStyle(fontSize: 26),
//       //             ),
//       //             const CheckBoxCategory(text: 'Alarm clock'),
//       //             const CheckBoxCategory(text: 'Door bell'),
//       //             const CheckBoxCategory(text: 'Door knock'),
//       //             const CheckBoxCategory(text: 'microwave'),
//       //             const CheckBoxCategory(text: 'speech'),
//       //             const CheckBoxCategory(text: 'Water sound'),
//       //             const CheckBoxCategory(text: 'Hazard sound'),
//       //           ],
//       //         ),
//       //       ),
//       //       Positioned(
//       //         bottom: 0,
//       //         width: MediaQuery.of(context).size.width,
//       //         child: const NavBarPerson(),
//       //       ),
//       //     ],
//       //   ));
//   }
// }
//
