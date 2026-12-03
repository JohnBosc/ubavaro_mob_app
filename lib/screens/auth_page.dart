import 'package:flutter/material.dart';
import 'package:ubavaro_mob_app/components/login_form.dart';
import 'package:ubavaro_mob_app/components/social_button.dart';
import 'package:ubavaro_mob_app/utils/config.dart';
import 'package:ubavaro_mob_app/utils/text.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Initialize Config here — MediaQuery is available and this runs before build.
    Config().init(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AppText.enText['welcome_text']!,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Config.spaceMedium,
              Row(
                children: <Widget>[
                  Text(
                    AppText.enText['signIn_text']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const SizedBox(width: 6), // small gap
                  Image.asset(
                    'assets/ubavaro_app.png',
                    height: 25,
                    fit: BoxFit.contain,
                    errorBuilder: (_, e, __) {
                      debugPrint('Icon error: $e');
                      return const Icon(
                        Icons.error,
                        color: Colors.red,
                        size: 18,
                      );
                    },
                  ),
                ],
              ),

              Config.spaceSmall,
              const LoginForm(),
              Config.spaceSmall,
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    AppText.enText['update_email']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Config.primaryColor,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              Center(
                child: Text(
                  AppText.enText['social-login']!,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                    color: const Color.fromARGB(255, 28, 25, 23),
                  ),
                ),
              ),
              Config.spaceSmall,
              // NOTE: no `const` here — SocialButton depends on runtime state.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  SocialButton(social: 'google', label: 'sign in with google'),
                ],
              ),
              Config.spaceSmall,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    AppText.enText['signUp_text']!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: Color.fromARGB(255, 28, 25, 23),
                    ),
                  ),
                  const Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 28, 25, 23),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
