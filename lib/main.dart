import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'Dash.dart';
import 'applocal.dart';
import 'config.dart';
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? mySharedPreferences;
AppLocale appLocale = AppLocale(Locale("ar"));

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  mySharedPreferences = await SharedPreferences.getInstance();

  if(mySharedPreferences!.getBool('login') != null){
    bool? isLogin = false;
    isLogin = mySharedPreferences!.getBool('login');

    if(isLogin == false){
      mySharedPreferences!.setString('lang', 'ar');
      mySharedPreferences!.setBool('login', false);
      mySharedPreferences!.setString('user', 'our client');
      mySharedPreferences!.setString('id', '0');
      mySharedPreferences!.setString('token', '0');
      mySharedPreferences!.setInt('cartCount', 0);
      mySharedPreferences!.setString('cheque_option', '0');

    }else{
      if (kDebugMode) {
        print('login status : $isLogin');
        print('Now login with token ${mySharedPreferences!.getString('token')}');

      }
    }
  }else{
    print('User Not Login');
    mySharedPreferences!.setString('lang', 'ar');
    mySharedPreferences!.setBool('login', false);
    mySharedPreferences!.setString('user', 'our client');
    mySharedPreferences!.setString('id', '0');
    mySharedPreferences!.setString('token', '0');
    mySharedPreferences!.setInt('cartCount', 0);
    mySharedPreferences!.setString('cheque_option', '0');
  }

  runApp(
    MyApp()
  );
}

class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);
  static void setLocale(BuildContext context, Locale newLocale) {
    _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state!.setLocale(newLocale);
  }

  // This widget is the root of your application.
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;
  setLocale(Locale locale) {
    setState(() {
      _locale = locale;
      print("set locsl${_locale}");
    });
  }


  Widget build(BuildContext context) {
    return MaterialApp(
      locale: _locale,
      localizationsDelegates: [
        AppLocale.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('en', ''), // English, no country code
        Locale('ar', ''), // Spanish, no country code
      ],
      localeResolutionCallback: (currentLang, supportLang) {
        if (currentLang != null) {
          for (Locale locale in supportLang) {
            if (locale.languageCode == currentLang.languageCode) {
              mySharedPreferences?.setString("lang", currentLang.languageCode);
              print("localeResolutionCallback ${currentLang.languageCode}");
              return currentLang;
            }
          }
        }
        print("localeResolutionCallback ${currentLang?.languageCode}");
        return supportLang.last;
      },
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        'home': (_) => Dash(),
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ignore: prefer_const_constructors
    return LayoutBuilder(builder: (context, constraints) {
      return OrientationBuilder(builder: (context, orientation) {
        SizeConfig().init(constraints, orientation);
        return AnimatedSplashScreen(
          splash: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: Stack(
                    children: <Widget>[
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          padding: EdgeInsets.all(16.0),
                          child: Image(
                            image: AssetImage("assets/MSE.png"),
                            width: SizeConfig.widthMultiplier! * 40,
                            height: SizeConfig.widthMultiplier! * 40,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ]),

          //const Align(
          //  alignment: Alignment.bottomCenter, child: Text('Car store')),

          nextScreen: Dash(),
          splashTransition: SplashTransition.scaleTransition,

          backgroundColor: Colors.white,
          splashIconSize: 400,
          duration: 3000,
        );
      });
    });
  }
}

class ChangeLang with ChangeNotifier {}
