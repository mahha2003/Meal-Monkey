import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = const Color(0xFFFC6011),
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      onPressed: onPressed,
      child: Text(text,style: TextStyle(color : Colors.white),),
    );
  }
}
    //  AppButton(
    //                 text: "Send",
    //                 onPressed: () {
    //                   Navigator.push(
    //                     context,
    //                     MaterialPageRoute(builder: (context) => OtpPage()),
    //                   );
    //                 },
    //               ),