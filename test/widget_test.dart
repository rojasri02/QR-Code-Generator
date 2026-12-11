
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_code_generator/main.dart';

void main() {
  testWidgets('QR Code Generator app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const QRCodeApp());

    expect(find.text('QR Magic'), findsOneWidget);
    expect(find.text('Create. Save. Share.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
