
import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/core/widget/custom_button.dart';
import 'package:grad/deaf/feauter/speechtotext/text.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceRecordingPage extends StatefulWidget {
  final String sourceLanguage;
  final String targetLanguage;

  VoiceRecordingPage(
      {required this.sourceLanguage, required this.targetLanguage});

  @override
  _VoiceRecordingPageState createState() => _VoiceRecordingPageState();
}

class _VoiceRecordingPageState extends State<VoiceRecordingPage> {
 
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _text = '';
  bool _isSpeechAvailable = false;

  @override
  
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _initializeSpeech();
    super.initState();
    _checkConnectivity();
    /*_subscription = Connectivity()
        .onConnectivityChanged
        .listen((ConnectivityResult result) {
      bool isConnected = result != ConnectivityResult.none;
      if (_isConnected != isConnected) {
        setState(() {
          _isConnected = isConnected;
        });
        if (!isConnected) {
          _buildOfflineUI();
        }
      }
    });*/
  }

 
  void _initializeSpeech() async {
       _isSpeechAvailable = await _speech.initialize(
      onStatus: (status) => print('onStatus: $status'),
      onError: (error) => print('onError: $error'),
    );
    setState(() {});
  }

 // late StreamSubscription<ConnectivityResult> _subscription;
  bool _isConnected = true;

  @override
  void dispose() {
   // _subscription.cancel();
    super.dispose();
  }


  Future<void> _checkConnectivity() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    setState(() {
      _isConnected = connectivityResult != ConnectivityResult.none;
      print('Connectivity status: $_isConnected');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      _isConnected
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomAppBar(
                    text: 'Record',
                    sizefont: 28.sp,
                    colorIcon: KPrubleColor,
                    colorText: kPrimaryColor,
                  ),
                  SizedBox(
                    height: 50.h,
                  ),
                  Text(
                    'Recognized Text:',
                    style: TextStyle(fontSize: 20),
                  ),
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey[200],
                      ),
                      child: Text(
                        _text,
                        style: TextStyle(fontSize: 20, color: Colors.black87),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: _isListening
                        ? SpinKitWave(color: kPinkColor, size: 50.0)
                        : SizedBox(height: 50),
                  ),
                  SizedBox(height: 20),
                  if (_isSpeechAvailable)
                    Center(
                      child: FloatingActionButton(
                        onPressed: _toggleListening,
                        backgroundColor:
                            _isListening ? Colors.red : KPrubleColor,
                        child: Icon(
                          _isListening ? Icons.stop : Icons.mic,
                          color: KWhiteColor,
                        ),
                      ),
                    )
                  else
                    Text(
                      'Speech recognition not available',
                      style: TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  SizedBox(height: 20),
                  CustomButton(
                    text: 'Translate',
                    onPressed: _text.isNotEmpty
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TranslationPage(
                                  text: _text,
                                  sourceLanguage: widget.sourceLanguage,
                                  targetLanguage: widget.targetLanguage,
                                ),
                              ),
                            );
                          }
                        : null,
                  )
                ],
              ),
            )
          : _buildOfflineUI(),
    );
  }

  Widget _buildOfflineUI() {
    return Padding(
      padding: const EdgeInsets.only(top: 170, left: 40, right: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/offline.png',
            height: 250,
            width: 250,
          ),
          Text(
            'No Internet',
            style: styles.textStyle24.copyWith(
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
              color: kPrimaryColor,
            ),
          ),
          Text(
            'Something wrong with your connection please check and try again. ',
            style: styles.textStyle14.copyWith(
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
                color: Color(0xff0E033880).withOpacity(0.5)),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  
  void _toggleListening() async {
   if (_isListening) {
      setState(() => _isListening = false);
      _speech.stop();
    }    else {
     
      setState(() => _isListening = true);
      _speech.listen(
        onResult: (result) {
          setState(() => _text = result.recognizedWords);
        },
        localeId: widget.sourceLanguage,
        listenMode: stt.ListenMode.dictation,
      );
    }
  }
}

