import 'package:flutter/material.dart';
import 'package:grad/deaf/feauter/transformation/view/widget/transformation_view_body.dart';

class TransformationView extends StatefulWidget {
  const TransformationView({super.key});

  @override
  State<TransformationView> createState() => _TransformationViewState();
}

class _TransformationViewState extends State<TransformationView> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: TransformationViewBody(),
    );
  }
}
