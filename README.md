# cw_video_compress

Compress video, strip audio, and generate thumbnails.

Maintained fork of [`video_compress`](https://github.com/jonataslaw/VideoCompress)
(MIT) with Swift Package Manager support and an AGP 8+ Android namespace.

## Usage

```dart
import 'package:cw_video_compress/cw_video_compress.dart';

final info = await VideoCompress.compressVideo(
  path,
  quality: VideoQuality.MediumQuality,
);
```

Public Dart API names (`VideoCompress`, `VideoQuality`, `MediaInfo`) match
upstream `video_compress`.
