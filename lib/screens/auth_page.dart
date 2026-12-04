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
    Config().init(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: ConstrainedBox(
                // 👈 ensures the column is at least as tall as the viewport,
                // so we can still push the bottom section down visually
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 30,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        AppText.enText['welcome_text']!,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Config.spaceBig(context),
                      Row(
                        children: <Widget>[
                          Flexible(
                            // 👈 prevents right overflow if text is long
                            child: Text(
                              AppText.enText['signIn_text']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Image.asset(
                            'assets/ubavaro_app.png',
                            height: 20,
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

                      Config.spaceSmall(context),
                      const LoginForm(),
                      Config.spaceSmall(context),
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

                      // 👇 use Expanded instead of Spacer inside IntrinsicHeight
                      const Expanded(child: SizedBox()),

                      Center(
                        child: Text(
                          AppText.enText['social-login']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Color.fromARGB(255, 28, 25, 23),
                          ),
                        ),
                      ),
                      Config.spaceSmall(context),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: SocialButton(
                              social: 'google',
                              label: 'sign in with google',
                            ),
                          ),
                        ],
                      ),
                      Config.spaceSmall(context),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center, // 👈 centers the group
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              AppText.enText['signUp_text']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: Color.fromARGB(255, 28, 25, 23),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 4),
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
          },
        ),
      ),
    );
  }
}
