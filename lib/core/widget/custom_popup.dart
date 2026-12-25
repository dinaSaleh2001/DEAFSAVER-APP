import 'package:flutter/material.dart';

class CustomPopup extends StatelessWidget {
  const CustomPopup({
    super.key,
    required this.message,
    required this.leftLabel,
    required this.rightLabel,
    required this.leftAction,
    required this.rightAction,
  });

  final String message;
  final String? leftLabel;
  final String? rightLabel;
  final VoidCallback? leftAction;
  final VoidCallback? rightAction;

  static void show({
    required BuildContext context,
    required String message,
    String? leftLabel,
    String? rightLabel,
    VoidCallback? leftAction,
    VoidCallback? rightAction,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return CustomPopup(
          message: message,
          leftLabel: leftLabel,
          rightLabel: rightLabel,
          leftAction: leftAction,
          rightAction: rightAction,
        );
      },
    );
  }

  static void showWithWrapper(
    BuildContext context, {
    required Widget wrapper,
  }) {
    showDialog(
      useRootNavigator: true,
      context: context,
      builder: (context) => wrapper,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (leftLabel != null)
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff1F0683),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: leftAction,
                      child: Text(leftLabel!),
                    ),
                  ),
                if (rightLabel != null) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: rightAction,
                      child: Text(rightLabel ?? "no"),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
