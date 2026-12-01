import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cw_video_compress/cw_video_compress.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('com.coffeeweb/cw_video_compress');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('VideoCompress API is available', () {
    expect(VideoCompress, isNotNull);
  });

  test('deleteAllCache invokes channel', () async {
    MethodCall? logged;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          logged = methodCall;
          return true;
        });
    await VideoCompress.deleteAllCache();
    expect(logged?.method, 'deleteAllCache');
  });
}
