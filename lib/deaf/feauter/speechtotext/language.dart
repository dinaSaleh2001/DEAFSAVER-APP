import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:grad/deaf/feauter/speechtotext/record.dart';
import 'package:grad/deaf/feauter/speechtotext/speechtotext.dart';

class LanguageSelectionPagespeech extends StatefulWidget {
  @override
  _LanguageSelectionPagespeechState createState() =>
      _LanguageSelectionPagespeechState();
}

class _LanguageSelectionPagespeechState
    extends State<LanguageSelectionPagespeech> {
  String _selectedSourceLanguage = 'ar'; 
  String _selectedTargetLanguage = 'en'; 
  final List<String> _languages = [
    'ar', // Arabic
    'en', // English
    'fr', // French
    'es', // Spanish
    'de', // German
   
  ];
  //late StreamSubscription<ConnectivityResult> _subscription;
  bool _isConnected = true;

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    /*  _subscription = Connectivity()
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
      body: _isConnected
          ? Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomAppBar(
                        text: 'Language',
                        sizefont: 28.sp,
                        colorIcon: KPrubleColor,
                        colorText: kPrimaryColor,
                      ),
                      SizedBox(
                        height: 50.h,
                      ),
                      Text(
                        'Select Language of Voice ',
                        style: styles.textStyle22,
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      Container(
                        height: 59.h,
                        width: MediaQuery.of(context).size.width,
                        padding: const EdgeInsets.only(
                          left: 23,
                          right: 10,
                          bottom: 10,
                          top: 10,
                        ),
                        decoration: BoxDecoration(
                          color: kPrimaryColor,
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: DropdownButton<String>(
                          dropdownColor: kPrimaryColor,
                          iconSize: 36,
                          iconEnabledColor: Colors.white,
                          underline: const SizedBox(),
                          borderRadius: BorderRadius.circular(15),
                          elevation: 10,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                          ),
                          value: _selectedSourceLanguage,
                          onChanged: (newValue) {
                            setState(() {
                              _selectedSourceLanguage = newValue!;
                            });
                          },
                          items: _languages
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(_getLanguageName(value)),
                            );
                          }).toList(),
                        ),
                      ),
                      SizedBox(
                        height: 50.h,
                      ),
                      Text(
                        'Select Language of Text ',
                        style: styles.textStyle22,
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      Container(
                        height: 59.h,
                        width: MediaQuery.of(context).size.width,
                        padding: const EdgeInsets.only(
                          left: 23,
                          right: 10,
                          bottom: 10,
                          top: 10,
                        ),
                        decoration: BoxDecoration(
                          color: kPrimaryColor,
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: DropdownButton<String>(
                          dropdownColor: kPrimaryColor,
                          iconSize: 36,
                          iconEnabledColor: Colors.white,
                          underline: const SizedBox(),
                          borderRadius: BorderRadius.circular(15),
                          elevation: 10,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                          ),
                          value: _selectedTargetLanguage,
                          onChanged: (newValue) {
                            setState(() {
                              _selectedTargetLanguage = newValue!;
                            });
                          },
                          items: _languages
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(_getLanguageName(value)),
                            );
                          }).toList(),
                        ),
                      ),
                      SizedBox(height: 20),
                      IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              content: Column(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.all(20),
                                    padding: const EdgeInsets.all(50),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      gradient: const RadialGradient(
                                        center: Alignment(0, -0),
                                        radius: 0.77,
                                        colors: <Color>[
                                          Color(0xffc405a6),
                                          Color(0x5bc405a6)
                                        ],
                                        stops: <double>[0, 1],
                                      ),
                                    ),
                                    child: Image.asset(
                                      'assets/images/frame-116-iDs.png',
                                      width: 69.w,
                                      height: 96.6.h,
                                    ),
                                  ),
                                  Text(
                                    'Welcome to Deaf Saver/!Get ready to transform the way you communicate',
                                    style: styles.textStyle20,
                                  ),
                                ],
                              ),
                              actions: [
                                Center(
                                  child: IconButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              VoiceRecordingPage(
                                            sourceLanguage:
                                                _selectedSourceLanguage,
                                            targetLanguage:
                                                _selectedTargetLanguage,
                                          ),
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.check_circle_outline_rounded,
                                      color: KPrubleColor,
                                      size: 50,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                          /*  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VoiceRecordingPage(
                          sourceLanguage: _selectedSourceLanguage,
                          targetLanguage: _selectedTargetLanguage,
                        ),
                      ),
                    );*/
                        },
                        icon: Icon(
                          Icons.arrow_circle_right_outlined,
                          size: 50,
                          color: kPinkColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  width: MediaQuery.of(context).size.width,
                  child: const NavBar(),
                ),
              ],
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

  String _getLanguageName(String code) {
    switch (code) {
      case 'ar':
        return 'Arabic';
      case 'en':
        return 'English';
      case 'fr':
        return 'French';
      case 'es':
        return 'Spanish';
      case 'de':
        return 'German';
      default:
        return 'Unknown';
    }
  }
}
