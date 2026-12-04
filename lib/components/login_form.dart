import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/components/button.dart';
import 'package:ubavaro_mob_app/utils/config.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _securityCodeController = TextEditingController();
  bool obsecurePass = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            cursorColor: Config.primaryColor,
            decoration: InputDecoration(
              hintText: 'Enter your registered email',
              labelText: 'Email',
              alignLabelWithHint: true,
              prefixIcon: const Icon(Icons.email_outlined),
              prefixIconColor: Config.primaryColor,
              // Idle (default) border — reset state
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFD6D3D1)),
              ),
              // Focused border — active state
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF0D9488), width: 2),
              ),
              // Base border (required when using OutlineInputBorder)
              border: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFD6D3D1)),
              ),
              // Optional: when the field is disabled
              disabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFD6D3D1)),
              ),
            ),
          ),
          Config.spaceSmall(context),
          TextFormField(
            controller: _securityCodeController,
            keyboardType:
                TextInputType.number, // 6-digit code → numeric keyboard
            cursorColor: Config.primaryColor,
            obscureText: obsecurePass, // <-- now actually hides/shows text
            decoration: InputDecoration(
              hintText: 'Enter your PIN code',
              labelText: 'PIN code',
              alignLabelWithHint: true,
              prefixIcon: const Icon(Icons.dialpad_outlined),
              prefixIconColor: Config.primaryColor,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    obsecurePass = !obsecurePass;
                  });
                },
                icon: obsecurePass
                    ? const Icon(
                        Icons.visibility_off_outlined,
                        color: Colors.black38,
                      )
                    : const Icon(
                        Icons.visibility_outlined,
                        color: Config.primaryColor,
                      ),
              ),
              // Idle (reset) border
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFD6D3D1)),
              ),
              // Focused / active border
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF0D9488), width: 2),
              ),
              // Base border
              border: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFD6D3D1)),
              ),
              // Disabled state
              disabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFD6D3D1)),
              ),
            ),
          ),
          Config.spaceSmall(context),
          Button(
            width: double.infinity,
            height: 40,
            title: 'Login',
            onPressed: () {
              Navigator.of(context).pushNamed('main');
            },
            disable: false,
          ),
        ],
      ),
    );
  }
}
