import 'package:claim_application/screens/claims_details_page.dart';
import 'package:claim_application/screens/home_page.dart';
import 'package:claim_application/screens/insurance_details_page.dart';
import 'package:claim_application/screens/login_page.dart';
import 'package:claim_application/screens/reimbushment_page.dart';
import 'package:claim_application/screens/welcome_page.dart';
import 'package:claim_application/screens/unknownPage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      unknownRoute: GetPage(name: '/notfound', page: () => UnknownRoutePage()),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => WelcomeScreen()),
        GetPage(
          name: '/second',
          page: () => LoginPage(),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: '/cate',
          page: () => HomePage(),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: '/responsivetable',
          page: () => InsuranceDetailPage(insurance: {}),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: '/customtable',
          page: () => ReimbursementPage(),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: '/sortabletable',
          page: () => ClaimDetailsPage(),
          transition: Transition.leftToRightWithFade,
        ),
      ],
    );
  }
}
