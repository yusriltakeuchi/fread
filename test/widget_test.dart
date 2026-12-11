import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';

void main() {
  testWidgets('badge renders its label', (tester) async {
    tester.view.physicalSize = const Size(375 * 2, 812 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, _) => const MaterialApp(
          home: Scaffold(body: FreadBadge(label: 'VERIFIED')),
        ),
      ),
    );

    expect(find.text('VERIFIED'), findsOneWidget);
  });
}
