import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/deaf/feauter/texttospeech/texttospeech.dart';
import 'package:translator/translator.dart';

class TranslationPage extends StatefulWidget {
  final String text;
  final String sourceLanguage;
  final String targetLanguage;

  TranslationPage(
      {required this.text,
      required this.sourceLanguage,
      required this.targetLanguage});

  @override
  _TranslationPageState createState() => _TranslationPageState();
}

class _TranslationPageState extends State<TranslationPage> {
  final translator = GoogleTranslator();
  String _translatedText = '';
  bool _isLoading = true;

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

  void _translateText() async {
    Translation translation = await translator.translate(widget.text,
        from: widget.sourceLanguage, to: widget.targetLanguage);
    setState(() {
      _translatedText = translation.text;
      _isLoading = false;
    });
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
      body: _isConnected
          ? Column(
              children: [
                CustomAppBar(
                  text: 'Audio',
                  sizefont: 28.sp,
                  colorIcon: KPrubleColor,
                  colorText: kPrimaryColor,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _isLoading
                      ? Center(child: CircularProgressIndicator())
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            /* Text(
                        'Original Text: ${widget.text}',
                        style: TextStyle(fontSize: 20),
                      ),*/
                            SizedBox(height: 20),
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
                                child: Column(
                                  children: [
                                    Text(
                                      '$_translatedText',
                                      style: styles.textStyle20,
                                    ),
                                    SizedBox(
                                      height: 100.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            GoRouter.of(context).pop();
                                            GoRouter.of(context).pop();
                                            GoRouter.of(context).pop();
                                            GoRouter.of(context).pop();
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
                                                    LanguageSelectionPage(),
                                              ),
                                            );
                                          },
                                          icon: const Icon(
                                            Icons.message,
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
