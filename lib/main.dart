import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:pusher_beams/pusher_beams.dart';
import 'package:qrpay/merchantlib/routes/routes.dart';
import 'package:qrpay/routes/routes.dart'as  user;
import 'package:qrpay/controller/referral/referral_controller.dart';
import 'package:qrpay/userProviders/airtimeProvider.dart';
import 'package:qrpay/userProviders/dataProvider.dart';
import 'package:qrpay/userProviders/depositProvideres.dart';
import 'package:qrpay/userProviders/educationProvider.dart';
import 'package:qrpay/userProviders/electricityProvider.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';
import 'package:qrpay/userProviders/insuranceProvider.dart';
import 'package:qrpay/userProviders/tvProvider.dart';
import 'package:qrpay/userProviders/virtualAccProv.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';
import 'backend/services/notification_service.dart';
import 'backend/utils/network_check/dependency_injection.dart';
import 'controller/app_settings/app_settings_controller.dart';
import 'language/language_controller.dart';
import 'utils/theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:provider/provider.dart';


Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Handling a background message: ${message.messageId}');
}


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();

 await Firebase.initializeApp();
  
  // Set background message handler (optional)
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);


  await ScreenUtil.ensureScreenSize();
  // Locking Device Orientation
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  NotificationService.init();
  // check internet connection
  InternetCheckDependencyInjection.init();
  GetStorage.init();
  // main app
  runApp(const MyApp());
}

// This widget is the root of your application
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    initPusherBeams();
    super.initState();
  }

  initPusherBeams() async {
    if (!kIsWeb) {
      await PusherBeams.instance
          .onMessageReceivedInTheForeground(_onMessageReceivedInTheForeground);
    }
    await _checkForInitialMessage();
  }

  Future<void> _checkForInitialMessage() async {
    final initialMessage = await PusherBeams.instance.getInitialMessage();
    if (initialMessage != null) {}
  }

  void _onMessageReceivedInTheForeground(Map<Object?, Object?> data) {
    NotificationService.showLocalNotificationPusher(
      title: data["title"].toString(),
      body: data["body"].toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 896),
      builder: (_, child) => MultiProvider(providers: [
            ChangeNotifierProvider(create: (_) => EducationProvider()),
                        ChangeNotifierProvider(create: (_) => InsuranceProvider()),
        ChangeNotifierProvider(create: (_) => ElectricityProvider()),
        ChangeNotifierProvider(create: (_) => VirtualAccountProvider()),
          ChangeNotifierProvider(create: (_) => AccountProvider()),
    ChangeNotifierProvider(create: (_) => DepositProvider()),

        ChangeNotifierProvider(create: (_) => TvSubscriptionProvider()),
            ChangeNotifierProvider(create: (_) => AirtimeProvider()),
          ChangeNotifierProvider(create: (_) => CryptoDepositProvider()),
          ChangeNotifierProvider(create: (_) => CryptoProvider()),
          ChangeNotifierProvider(create: (_) => DataTopupProvider()),
   
        // Add other providers here as you create them
      ],
        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: Themes.light,
          darkTheme: Themes.dark,
          themeMode: Themes().theme,
          navigatorKey: Get.key,
        
          ///TODO'::::::::::::::::::Here HERE HERE!!!!!!!!!!';
          //// Routes.fynxSplash, Routes.splashScreen, Routes.tsaroSplash,
          // initialRoute: Routes.tsaroSplash, // Routes.tsaroSplash, // FOr tsaro Start Screen
          // initialRoute:
          //     Routes.splashScreen, // Routes.fynxSplash, // For fynix Start Screen
          initialRoute: user.Routes.splashScreen, //Routes.splashScreen, // For ZERTH Pay
          getPages: [
            ...user.Routes.list, 

                      ...Routes.list,

          ],
          initialBinding: BindingsBuilder(
            () {
              Get.put(LanguageController(), permanent: true);
              Get.put(AppSettingsController(), permanent: true);
              Get.lazyPut<ReferralController>(() => ReferralController());
            },
          ),
          builder: (context, widget) {
            ScreenUtil.init(context);
            final languageController = Get.find<LanguageController>();
        
            return Obx(
              () => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(1.0)),
                child: Directionality(
                  textDirection: languageController.isLoading
                      ? TextDirection.ltr
                      : languageController.languageDirection,
                  child: widget!,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
