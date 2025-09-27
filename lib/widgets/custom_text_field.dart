import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String? hintText;
  final String? hintImage;
  final bool obscureText;
  final bool isPassword;
  final bool isLocation;
  final bool readOnly;
  final TextEditingController? controller;
  final VoidCallback? onTap; // ✅ added onTap

  const CustomTextField({
    Key? key,
    this.hintText,
    this.hintImage,
    this.obscureText = false,
    this.isPassword = false,
    this.isLocation = false,
    this.readOnly = false,
    this.controller,
    this.onTap, // ✅ receive onTap
  }) : super(key: key);

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  bool _isTextEntered = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;

    widget.controller?.addListener(() {
      setState(() {
        _isTextEntered = widget.controller!.text.isNotEmpty;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          alignment: Alignment.centerLeft,
          children: [
            TextField(
              controller: widget.controller,
              obscureText: _obscureText,
              readOnly: widget.readOnly,
              onTap: widget.onTap, // ✅ use onTap
              style: const TextStyle(
                fontSize: 14,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400, // INPUT TEXT STYLE
                color: Color(0xFF777E90),     // INPUT TEXT COLOR
              ),
              decoration: InputDecoration(
                hintText: (!_isTextEntered && widget.hintImage != null)
                    ? null
                    : widget.hintText,
                hintStyle: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500, // HINT TEXT STYLE
                  color: Color(0xFF23262F),     // HINT TEXT COLOR
                ),
                border: InputBorder.none,
                suffixIcon: widget.isPassword
                    ? GestureDetector(
                  onTap: () => setState(() => _obscureText = !_obscureText),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset(
                      _obscureText ? 'assets/hidden-eye.png' : 'assets/eye.png',
                      width: 20,
                    ),
                  ),
                )
                    : null,
              ),
            ),

            // Image hint
            if (widget.hintImage != null && !_isTextEntered)
              Positioned(
                left: 4,
                child: Image.asset(
                  widget.hintImage!,
                  width: 160,
                  fit: BoxFit.contain,
                ),
              ),

            // Location icon
            if (widget.isLocation)
              Positioned(
                right: 10,
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: Image.asset(
                    'assets/Location.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 0.1),
        Container(
          height: 1,
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: Color(0xFFDADADA),
                width: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class TextFieldLabel extends StatelessWidget {
  final String label;
  const TextFieldLabel(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w400,
        color: Color(0xFF777E90),
      ),
    );
  }
}
