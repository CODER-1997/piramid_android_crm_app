import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_screen_lock/flutter_screen_lock.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:piramid_teacher_app/constants/utils.dart';
import 'package:piramid_teacher_app/screens/admin/admin_home_screen.dart';
import 'package:piramid_teacher_app/screens/auth/login.dart';
import 'package:piramid_teacher_app/screens/home/home_screen.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';
import 'package:upgrader/upgrader.dart';

import 'constants/lang.dart';
import 'firebase_options.dart';


void main() async {
  await GetStorage.init();

    WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseFirestore.instance.settings = Settings(persistenceEnabled: true);
  await Upgrader.clearSavedSettings();


    runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Teachers app'),
      translations: LanguageTranslations(),
      locale: Locale(
          box.read("lang_code_1") ?? 'en', box.read('lang_code_2') ?? 'UZ'),
      fallbackLocale: Locale(
          box.read("lang_code_1") ?? 'en', box.read('lang_code_2') ?? 'UZ'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var box = GetStorage();

  Future<void> requestSmsPermission() async {
    PermissionStatus status = await Permission.sms.request();

    if (status.isGranted) {
      print("Permission granted");
    } else if (status.isDenied) {
      print("Permission denied. Please grant the permission.");
      await Permission.sms.request();
    } else if (status.isPermanentlyDenied) {
      print("Permission permanently denied. Opening app settings...");
      openAppSettings();
    }
  }

  @override
  void initState() {
    super.initState();
    getAppVersion();
    requestSmsPermission();

    if (box.read('passcode') != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        screenLock(
          context: context,
          canCancel: false,
          correctString: box.read('passcode'),
          onUnlocked: () {
            // Navigate to the home screen after unlocking
            Get.back();
          },
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: box.read('isLogged') == null
            ? Login()
            : (box.read('isLogged') == '0094'
                ? AdminHomeScreen()
                : HomeScreen()),
      ),
    );
  }
}
