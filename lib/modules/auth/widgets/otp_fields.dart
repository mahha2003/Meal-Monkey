import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpField extends StatefulWidget {
  final int length;
  final Function(String) onCompleted;

  const OtpField({super.key, this.length = 4, required this.onCompleted});

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  @override
  void initState() {
    super.initState();

    controllers = List.generate(
      widget.length,
      (index) => TextEditingController(),
    );

    focusNodes = List.generate(widget.length, (index) => FocusNode());
  }

  void checkComplete() {
    String code = controllers.map((e) => e.text).join();

    if (code.length == widget.length) {
      widget.onCompleted(code);
    }
  }

  @override
  void dispose() {
    for (var c in controllers) {
      c.dispose();
    }

    for (var f in focusNodes) {
      f.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: List.generate(widget.length, (index) {
        return SizedBox(
          width: size.width * 0.16,
          height: size.width * 0.16,

          child: TextField(
            controller: controllers[index],
            focusNode: focusNodes[index],

            textAlign: TextAlign.center,

            keyboardType: TextInputType.number,

            maxLength: 1,

            obscureText: true,
            obscuringCharacter: '*',

            style: TextStyle(
              fontSize: size.width * 0.06,
              fontWeight: FontWeight.bold,
              color: const Color(0xff4A4B4D),
            ),

            inputFormatters: [FilteringTextInputFormatter.digitsOnly],

            decoration: InputDecoration(
              counterText: "",

              hintText: "*",

              hintStyle: TextStyle(
                color: const Color(0xffB6B7B7),
                fontSize: size.width * 0.05,
              ),

              filled: true,
              fillColor: Colors.grey[200],

              contentPadding: EdgeInsets.zero,

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Color(0xFFFC6011),
                  width: 2,
                ),
              ),
            ),

            onChanged: (value) {
              // 🔥 الانتقال للحقل التالي
              if (value.isNotEmpty) {
                if (index < widget.length - 1) {
                  FocusScope.of(context).requestFocus(focusNodes[index + 1]);
                } else {
                  focusNodes[index].unfocus();
                }
              }

              // 🔥 الرجوع للخلف عند الحذف
              if (value.isEmpty && index > 0) {
                FocusScope.of(context).requestFocus(focusNodes[index - 1]);
              }

              checkComplete();
            },

            onTap: () {
              controllers[index].selection = TextSelection.fromPosition(
                TextPosition(offset: controllers[index].text.length),
              );
            },
          ),
        );
      }),
    );
  }
}
