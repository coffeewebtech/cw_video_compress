Pod::Spec.new do |s|
  s.name             = 'cw_video_compress'
  s.version          = '1.0.1'
  s.swift_version    = '5.0'
  s.summary          = 'Video compress plugin with Swift Package Manager support.'
  s.description      = <<-DESC
Maintained fork of video_compress with SPM support.
                       DESC
  s.homepage         = 'https://github.com/coffeewebtech/cw_video_compress'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'CoffeeWeb' => 'coffeewebtech@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files = 'cw_video_compress/Sources/cw_video_compress/**/*.swift'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
end
