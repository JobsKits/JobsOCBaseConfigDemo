Pod::Spec.new do |spec|
  spec.name                = 'TelegramOCUIKitRuntimeUtils'
  spec.version             = '1.0.0'
  spec.summary             = 'UIKitRuntimeUtils · 上游源码与 Objective-C 运行示例'
  spec.homepage            = 'https://github.com/TelegramMessenger/Telegram-iOS/tree/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/UIKitRuntimeUtils'
  spec.license             = { :type => 'GPL-2.0', :file => 'COPYING' }
  spec.author              = ['Telegram-iOS contributors', 'Jobs']
  spec.platform            = :ios, '15.0'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'TelegramOCUIKitRuntimeUtils'
  spec.header_mappings_dir = 'Core'
  spec.source_files        = 'Core/**/*.{h,hpp,c,cc,cpp,m,mm}'
  spec.public_header_files = 'Core/TelegramOCUIKitRuntimeUtils.h', 'Core/Upstream/Source/**/*.h'
  spec.frameworks          = 'Foundation', 'UIKit', 'WebKit'
  spec.dependency 'TelegramOCSupport'
  spec.dependency 'TelegramOCAsyncDisplayKit'
  spec.dependency 'TelegramOCObjCRuntimeUtils'
  spec.pod_target_xcconfig = {
    'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/Core" "$(PODS_TARGET_SRCROOT)/Core/Upstream/Source" "$(PODS_ROOT)/Headers/Public/TelegramOCAsyncDisplayKit/TelegramOCAsyncDisplayKit/Upstream/Source/PublicHeaders" "$(PODS_ROOT)/Headers/Public/TelegramOCObjCRuntimeUtils/TelegramOCObjCRuntimeUtils/Upstream/Source"',
    'GCC_PREPROCESSOR_DEFINITIONS' => '$(inherited) MINIMAL_ASDK=1 AS_INITIALIZE_FRAMEWORK_MANUALLY=1'
  }
end
