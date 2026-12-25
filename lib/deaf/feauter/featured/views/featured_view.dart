// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:grad/config/service_locator.dart';
import 'package:grad/deaf/feauter/featured/views/widget/featured_view_body.dart';
import 'package:grad/deaf/feauter/profile/data/profile_services.dart';

class FeaturedView extends StatefulWidget {
  const FeaturedView({super.key});

  @override
  State<FeaturedView> createState() => _FeaturedViewState();
}

class _FeaturedViewState extends State<FeaturedView> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     sl<ProfileServices>().getProfile(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FeaturedViewBody(),
    );
  }
}
