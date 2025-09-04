///////// Login pages////////////

import 'package:flutter/material.dart';
import 'package:ourpro/data/user.dart';
import 'package:ourpro/helper/connectivity_service.dart';
import 'package:ourpro/helper/workmanager.dart';
import 'package:workmanager/workmanager.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  var _passControlller = TextEditingController();
  @override
  void dispose() {
    _emailController.dispose();
    _passControlller.dispose();
    super.dispose();
  }

  void checkInternet() async {
    final connectivityService = ConnectivityService();
    bool isOnline = await connectivityService.isConnected();
    if (isOnline) {
      print('متصل بالإنترنت');
    } else {
      print('غير متصل بالإنترنت');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkInternet();
    Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: true, // اجعلها false للإصدار النهائي
    );

    Workmanager().registerPeriodicTask(
      "syncTask",
      "syncReceipts",
      frequency: const Duration(minutes: 15), // أقل مدة هي 15 دقيقة
      constraints: Constraints(
        networkType: NetworkType.connected, // يعمل فقط عند توفر الإنترنت
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              Theme.of(context).colorScheme.tertiaryContainer,
              Theme.of(context).colorScheme.onPrimaryFixedVariant
            ], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Center(
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: 300,
                      
                      height: 500,
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Theme.of(context).colorScheme.background),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                              child: Image.asset(
                            'assets/images/hf.png',
                            cacheWidth: 200,
                          )),
                          // Text(
                          //   'تسجيل الدخول',
                          //   //textAlign: TextAlign.center,
                          //   style: TextStyle(
                          //     fontSize: 20.0,
                          //     fontWeight: FontWeight.bold,
                          //     color: Theme.of(context)
                          //         .colorScheme
                          //         .onPrimaryContainer,
                          //   ),
                          // ),
                          const SizedBox(height: 50.0),
                          TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide(
                                      color: Color.fromARGB(255, 198, 83, 83))),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide(
                                      color: Color.fromARGB(255, 218, 3, 3))),
                              labelText: 'اسم المستخدم',
                              labelStyle: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold),
                              prefixIcon: const Icon(
                                Icons.supervised_user_circle,
                                color: Color.fromARGB(255, 20, 17, 17),
                              ),
                            ),
                            keyboardType: TextInputType.emailAddress,
                            //  validator: (value) {
                            //    if (value == null || value.isEmpty) {
                            //    return 'Please enter your email';
                            //   }
                            //   if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                            //     return 'Please enter a valid email';
                            //   }
                            //   return null;
                            //  },
                          ),
                          const SizedBox(height: 20.0),
                          TextFormField(
                            controller: _passControlller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide()),
                              labelText: 'كلمة المرور',
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide(
                                      color: Color.fromARGB(255, 218, 3, 3))),
                              prefixIcon: const Icon(Icons.lock,
                                  color: Color.fromARGB(255, 0, 0, 0)),
                              labelStyle: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold),
                            ),
                            obscureText: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك 1أدخل كلمة المرور';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20.0),
                          // Align(
                          //   alignment: Alignment.centerRight,
                          //   child: TextButton(
                          //     onPressed: () {
                          //       // Implement forgot password logic
                          //     },
                          //     child: const Text(
                          //       'نسيت كلمة السر ؟',
                          //       style: TextStyle(
                          //           color: Color.fromARGB(255, 218, 3, 3),
                          //           fontSize: 17),
                          //     ),
                          //   ),
                          // ),
                          const SizedBox(height: 20.0),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                            ),
                            onPressed: () async {
                              if (filterLogin(_emailController.text,
                                  _passControlller.text)) {
                                textStorage.instance.user_name =
                                    _emailController.text;
                                var res = await Navigator.pushReplacementNamed(
                                    context, "/HomePage");
                                print("=========== RES: ${res}");
                              }
                            },
                            child: const Padding(
                              padding: EdgeInsets.all(13),
                              child: Text(
                                'دخول',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     const Text(
                          //       'ليس لديك حساب ؟',
                          //       style: TextStyle(
                          //         fontSize: 18,
                          //         fontWeight: FontWeight.bold,
                          //       ),
                          //     ),
                          //     TextButton(
                          //       onPressed: () {
                          //         // Navigate to the registration page
                          //       },
                          //       child: const Text(
                          //         'تسجيل',
                          //         style: TextStyle(
                          //             color: Color.fromARGB(255, 218, 3, 3)),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool filterLogin(String email, String password) {
    if (userData
        .where(
            (element) => element.name == email && element.password == password)
        .toList()
        .isNotEmpty) {
      return true;
    }
    return false;
  }
}

class textStorage {
  textStorage._privatConstractor();
  static final textStorage instance = textStorage._privatConstractor();
  String user_name = '';
}
