Pod::Spec.new do |s|
  s.name             = 'flutter_paddle_ocr_v5'
  s.version          = '0.0.1'
  s.summary          = 'On-device OCR for Flutter, powered by PaddleOCR-compatible PP-OCR models and ONNX Runtime.'
  s.description      = <<-DESC
On-device OCR for Flutter. Wraps a PaddleOCR-style mobile OCR pipeline
(detection -> optional angle classification -> recognition) behind a
Flutter MethodChannel handler.
                       DESC
  s.homepage         = 'https://github.com/mencomao/flutter-paddle-ocr'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Mencomao' => 'opensource@mencomao.com' }
  s.source           = { :path => '.' }

  s.source_files     = 'Classes/**/*.{h,hpp,m,mm,cpp}', 'Classes/**/*.swift'
  s.public_header_files = 'Classes/PaddleOcrEngine.h'

  s.dependency       'Flutter'
  s.dependency       'onnxruntime-c', '~> 1.24'
  s.dependency       'OpenCV', '~> 4.3.0'
  s.platform         = :ios, '15.1'
  s.swift_version    = '5.0'

  s.pod_target_xcconfig = {
    'DEFINES_MODULE'                       => 'YES',
    'CLANG_CXX_LANGUAGE_STANDARD'          => 'c++17',
    'CLANG_CXX_LIBRARY'                    => 'libc++',
    'HEADER_SEARCH_PATHS'                  => [
      '"$(PODS_ROOT)/Headers/Public/onnxruntime-c"',
    ].join(' '),
    'GCC_PREPROCESSOR_DEFINITIONS'         => 'TARGET_IOS=1',
    # opencv2.framework is missing an arm64-simulator slice; fall back to
    # Rosetta (x86_64) on Apple Silicon simulators.
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64',
  }
  s.user_target_xcconfig = {
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64',
  }
end
