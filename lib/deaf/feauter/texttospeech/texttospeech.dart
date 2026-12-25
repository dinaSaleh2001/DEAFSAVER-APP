import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:convert';
import 'package:flutter_spinkit/flutter_spinkit.dart'; 

class LanguageSelectionPage extends StatefulWidget {
  @override
  _LanguageSelectionPageState createState() => _LanguageSelectionPageState();
}

class _LanguageSelectionPageState extends State<LanguageSelectionPage> {
  String _selectedInputLanguage = 'ar';
  String _selectedTranslationLanguage = 'en';

  final Map<String, String> languageNames = {
    'ar': 'Arabic',
    'en': 'English',
    'es': 'Spanish',
    'fr': 'French',
    'de': 'German',
    'it': 'Italian',
  };
  // late StreamSubscription<ConnectivityResult> _subscription;
  bool _isConnected = true;

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    /* _subscription = Connectivity()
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
    //_subscription.cancel();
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
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: <Widget>[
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
                          value: _selectedInputLanguage,
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedInputLanguage = newValue!;
                            });
                          },
                          items: languageNames.entries
                              .map<DropdownMenuItem<String>>((entry) {
                            return DropdownMenuItem<String>(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                        ),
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
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                          ),
                          underline: const SizedBox(),
                          iconSize: 36,
                          iconEnabledColor: Colors.white,
                          dropdownColor: kPrimaryColor,
                          elevation: 10,
                          borderRadius: BorderRadius.circular(15),
                          value: _selectedTranslationLanguage,
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedTranslationLanguage = newValue!;
                            });
                          },
                          items: languageNames.entries
                              .map<DropdownMenuItem<String>>((entry) {
                            return DropdownMenuItem<String>(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                        ),
                      ),
                      SizedBox(height: 20),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TextInputPage(
                                inputLanguage: _selectedInputLanguage,
                                translationLanguage:
                                    _selectedTranslationLanguage,
                              ),
                            ),
                          );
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
}

class TextInputPage extends StatefulWidget {
  final String inputLanguage;
  final String translationLanguage;

  TextInputPage(
      {required this.inputLanguage, required this.translationLanguage});

  @override
  _TextInputPageState createState() => _TextInputPageState();
}

class _TextInputPageState extends State<TextInputPage> {
  final TextEditingController _textController = TextEditingController();
  // late StreamSubscription<ConnectivityResult> _subscription;
  bool _isConnected = true;

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    /* _subscription = Connectivity()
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
    Object? valueChoose;
    return Scaffold(
      body: _isConnected
          ? Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CustomAppBar(
                        text: 'Text',
                        sizefont: 28.sp,
                        colorIcon: KPrubleColor,
                        colorText: kPrimaryColor,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 26,
                          right: 34,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Enter text',
                              style: styles.textStyle14,
                            ),
                            Text(
                              'Optional',
                              style: styles.textStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                color: const Color(0xffA3A3A3),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 26,
                          right: 34,
                        ),
                        child: TextField(
                            controller: _textController,
                            decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => TranslationPage(
                                          text: _textController.text,
                                          inputLanguage: widget.inputLanguage,
                                          translationLanguage:
                                              widget.translationLanguage,
                                        ),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.help_outline_outlined,
                                    color: Color(
                                      0xffA3A3A3,
                                    ),
                                  ),
                                ),
                                prefixIcon: Icon(
                                  Icons.check_circle_outlined,
                                  color: Color(
                                    0xffA3A3A3,
                                  ),
                                ),
                                hintText: 'Type something here...',
                                hintStyle: styles.textStyle14.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xffA3A3A3),
                                ),
                                border: OutlineInputBorder())
                            //  InputDecoration(labelText: 'Enter text'),
                            ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      SizedBox(
                        height: 435.h,
                        width: MediaQuery.of(context).size.width,
                      ),
                      NavBar(),
                    ],
                  ),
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
}

class TranslationPage extends StatefulWidget {
  final String text;
  final String inputLanguage;
  final String translationLanguage;

  TranslationPage(
      {required this.text,
      required this.inputLanguage,
      required this.translationLanguage});

  @override
  _TranslationPageState createState() => _TranslationPageState();
}

class _TranslationPageState extends State<TranslationPage> {
  bool _isLoading = false;
  String _translatedText = '';
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _translateText();
    super.initState();
    _checkConnectivity();
    /* _subscription = Connectivity()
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

  Future<void> _translateText() async {
    final String apiUrl = 'https://xavi125.pythonanywhere.com/api/translate';

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final request = http.MultipartRequest('POST', Uri.parse(apiUrl));
      request.fields['source_lang'] = widget.inputLanguage;
      request.fields['target_lang'] = widget.translationLanguage;
      request.fields['text'] = widget.text;

      final response = await request.send();

      if (response.statusCode == 200) {
        final responseString = await response.stream.bytesToString();
        final Map<String, dynamic> responseData = jsonDecode(responseString);
        setState(() {
          _translatedText =
              responseData['translation'] ?? 'Translation not available';
        });
      } else {
        final responseString = await response.stream.bytesToString();
        setState(() {
          _errorMessage =
              'error: ${response.statusCode}. message: ${response.reasonPhrase}. reply: $responseString';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'error during translation: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  //late StreamSubscription<ConnectivityResult> _subscription;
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
      body: _isConnected
          ? Column(
              children: <Widget>[
                CustomAppBar(
                  text: 'Text',
                  sizefont: 28.sp,
                  colorIcon: KPrubleColor,
                  colorText: kPrimaryColor,
                ),
                Container(
                  margin: const EdgeInsets.all(
                    15,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 43,
                  ),
                  color: const Color(0xffCCCCCC),
                  child: SingleChildScrollView(
                    child: _isLoading
                        ? SpinKitCircle(
                            color: kPinkColor,
                            size: 50.0,
                          )
                        : _errorMessage.isNotEmpty
                            ? Text(
                                'you should enter the text',
                                //_errorMessage,
                                style: TextStyle(color: Colors.red),
                              )
                            : Column(
                                children: [
                                  Text(
                                    '$_translatedText',
                                    style: styles.textStyle20,
                                  ),
                                  SizedBox(
                                    height: 100.h,
                                  ),
                                  if (_translatedText.isNotEmpty)
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                            Navigator.pop(context);
                                            Navigator.pop(context);
                                          },
                                          icon: const Icon(
                                            Icons.cancel_outlined,
                                            size: 50,
                                            color: KPrubleColor,
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    AudioPlayerPage(
                                                  text: _translatedText,
                                                  translationLanguage: widget
                                                      .translationLanguage,
                                                ),
                                              ),
                                            );
                                          },
                                          icon: const Icon(
                                            Icons.check_circle_outline_rounded,
                                            size: 50,
                                            color: KPrubleColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                  ),
                ),
                SizedBox(height: 20),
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
}

class AudioPlayerPage extends StatefulWidget {
  final String text;
  final String translationLanguage;

  AudioPlayerPage({required this.text, required this.translationLanguage});

  @override
  _AudioPlayerPageState createState() => _AudioPlayerPageState();
}

class _AudioPlayerPageState extends State<AudioPlayerPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String _errorMessage = '';
  final ValueNotifier<bool> _isPlaying = ValueNotifier<bool>(false);
  /*Duration _duration = Duration.zero;
  Duration _position = Duration.zero;*/

  @override
  void initState() {
    super.initState();
    _audioPlayer.onPlayerStateChanged.listen((state) {
      _isPlaying.value = state == PlayerState.playing;
    });
    /*  _audioPlayer.onDurationChanged.listen((newDuration) {
      setState(() {
        _duration = newDuration;
      });
    });
    _audioPlayer.onPositionChanged.listen((newPosition) {
      setState(() {
        _position = newPosition;
      });
    });*/
    _convertTextToSpeech();
    super.initState();
    _checkConnectivity();
    /* _subscription = Connectivity()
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

  Future<void> _convertTextToSpeech() async {
    final url = Uri.parse(
        'https://xavi125.pythonanywhere.com/api/speech?text=${widget.text}&lang=${widget.translationLanguage}');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/speech.mp3');
      await file.writeAsBytes(response.bodyBytes);
      await _audioPlayer.play(DeviceFileSource(file.path));
    } else {
      setState(() {
        _errorMessage = 'Failed to convert text to speech';
      });
    }
  }

  //late StreamSubscription<ConnectivityResult> _subscription;
  bool _isConnected = true;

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
          ? Column(
              children: <Widget>[
                CustomAppBar(
                  text: 'Audio',
                  sizefont: 28.sp,
                  colorIcon: KPrubleColor,
                  colorText: kPrimaryColor,
                ),
                SizedBox(
                  height: 100.h,
                ),
                if (_errorMessage.isNotEmpty)
                  Text(
                    _errorMessage,
                    style: TextStyle(color: Colors.red),
                  ),
                ValueListenableBuilder<bool>(
                  valueListenable: _isPlaying,
                  builder: (context, isPlaying, child) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          isPlaying
                              ? Icon(Icons.volume_up,
                                  size: 50, color: kPinkColor)
                              : Icon(Icons.volume_off,
                                  size: 50, color: Colors.grey),
                        ],
                      ),
                    );
                  },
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

  @override
  void dispose() {
    _audioPlayer.dispose();
    _isPlaying.dispose();
    //_subscription.cancel();
    super.dispose();
  }
}
