import 'package:flutter/material.dart';
import 'package:home_decor/features/splash/controller/splash_controller.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => SplashController(),
      builder: (BuildContext context, Widget? child) {
        final controller = context.read<SplashController>();
        return Scaffold(
          backgroundColor: Color(0xFFF4B5A4),
          body: FutureBuilder(
            future: controller.resolveDestination(),
            builder: (BuildContext context, AsyncSnapshot snapShot) {
              if (snapShot.hasData &&
                  snapShot.connectionState == ConnectionState.done) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  controller.navigateOnce(context, snapShot.data!);
                });
              }
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/splash_image.png",
                      width: 150,
                      height: 150,
                    ),
                    Text(
                      'HOME',
                      style: TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontSize: 60,
                        fontWeight: FontWeight.w600,
                        height: 0.9,
                      ),
                    ),
                    Text(
                      'DECOR',
                      style: TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontSize: 34,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 13,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
