Pod::Spec.new do |spec|
  spec.name                = 'TelegramOCAsyncDisplayKit'
  spec.version             = '1.0.0'
  spec.summary             = 'AsyncDisplayKit · 上游源码与 Objective-C 运行示例'
  spec.homepage            = 'https://github.com/TelegramMessenger/Telegram-iOS/tree/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/AsyncDisplayKit'
  spec.license             = { :type => 'Apache-2.0', :file => 'Core/Upstream/LICENSE' }
  spec.author              = ['Telegram-iOS contributors', 'Jobs']
  spec.platform            = :ios, '15.0'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'TelegramOCAsyncDisplayKit'
  spec.header_mappings_dir = 'Core'
  spec.source_files        = 'Core/**/*.{h,hpp,c,cc,cpp,m,mm}'
  spec.public_header_files = 'Core/TelegramOCAsyncDisplayKit.h', 'Core/Upstream/Source/PublicHeaders/**/*.h'
  spec.frameworks          = 'Foundation', 'UIKit', 'CoreGraphics', 'CoreMedia', 'CoreText', 'QuartzCore'
  spec.libraries           = 'c++'
  spec.dependency 'TelegramOCSupport'
  spec.pod_target_xcconfig = {
    'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/Core" "$(PODS_TARGET_SRCROOT)/Core/Upstream/Source/PublicHeaders"',
    'GCC_PREPROCESSOR_DEFINITIONS' => '$(inherited) MINIMAL_ASDK=1 AS_INITIALIZE_FRAMEWORK_MANUALLY=1',
    'CLANG_CXX_LANGUAGE_STANDARD' => 'c++17'
  }
end
