import 'package:blog_club/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  static const int LOGIN_TAB = 0;
  static const int SINGUP_TAB = 1;
  int selectedTabIndex = LOGIN_TAB;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Assets.img.icons.logo.svg(width: 100),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 70,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    selectedTabIndex = LOGIN_TAB;
                                  });
                                },
                                child: Text(
                                  'Login'.toUpperCase(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        color: selectedTabIndex == LOGIN_TAB
                                            ? Colors.white
                                            : Colors.white54,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            Expanded(
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    selectedTabIndex = SINGUP_TAB;
                                  });
                                },
                                child: Text(
                                  'Sign Up'.toUpperCase(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        color: selectedTabIndex == SINGUP_TAB
                                            ? Colors.white
                                            : Colors.white54,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(32),
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: selectedTabIndex == LOGIN_TAB
                              ? _Login()
                              : _SignUp(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Login extends StatelessWidget {
  const _Login();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome Back', style: Theme.of(context).textTheme.titleLarge),
        SizedBox(height: 8),
        Text(
          'Sign in with your account',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(labelText: 'Username'),
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 8),
        PasswordTextField(),
        SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {},
          style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
            minimumSize: WidgetStateProperty.all(
              Size(MediaQuery.of(context).size.width, 50),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
          child: Text('Login', style: TextStyle(color: Colors.white)),
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Forgot your password ?'),
            SizedBox(width: 4),
            TextButton(onPressed: () {}, child: Text('Reset here')),
          ],
        ),
        SizedBox(height: 16),
        Center(
          child: Column(
            children: [
              Text('or sign in with'.toUpperCase()),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.img.icons.google.image(width: 32, height: 32),
                  SizedBox(width: 24),
                  Assets.img.icons.facebook.image(width: 32, height: 32),
                  SizedBox(width: 24),
                  Assets.img.icons.twitter.image(width: 32, height: 32),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SignUp extends StatelessWidget {
  const _SignUp();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome to blog club',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        SizedBox(height: 8),
        Text(
          'Please enter your information',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(labelText: 'Fullname'),
          keyboardType: TextInputType.text,
        ),
        SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(labelText: 'Username'),
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 8),
        PasswordTextField(),
        SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {},
          style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
            minimumSize: WidgetStateProperty.all(
              Size(MediaQuery.of(context).size.width, 50),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
          child: Text('Sign up', style: TextStyle(color: Colors.white)),
        ),
        SizedBox(height: 16),
        Center(
          child: Column(
            children: [
              Text('or sign up with'.toUpperCase()),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.img.icons.google.image(width: 32, height: 32),
                  SizedBox(width: 24),
                  Assets.img.icons.facebook.image(width: 32, height: 32),
                  SizedBox(width: 24),
                  Assets.img.icons.twitter.image(width: 32, height: 32),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({super.key});

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      enableSuggestions: false,
      autocorrect: false,
      decoration: InputDecoration(
        labelText: 'Password',
        suffix: InkWell(
          onTap: () {
            setState(() {
              obscureText = !obscureText;
            });
          },
          child: Text(
            obscureText ? 'Show' : 'Hide',
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).primaryColor,
            ),
          ),
        ),
      ),
      keyboardType: TextInputType.text,
    );
  }
}
