import 'package:material_ui/material_ui.dart';
import 'package:cw_video_compress/cw_video_compress.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('cw_video_compress example')),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              await VideoCompress.deleteAllCache();
            },
            child: const Text('Clear cache'),
          ),
        ),
      ),
    );
  }
}
