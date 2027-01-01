Pod::Spec.new do |spec|
  spec.name                = 'TelegramOCNumberPluralizationForm'
  spec.version             = '1.0.0'
  spec.summary             = 'NumberPluralizationForm · 上游源码与 Objective-C 运行示例'
  spec.homepage            = 'https://github.com/TelegramMessenger/Telegram-iOS/tree/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/submodules/NumberPluralizationForm'
  spec.license             = { :type => 'GPL-2.0', :file => 'COPYING' }
  spec.author              = ['Telegram-iOS contributors', 'Jobs']
  spec.platform            = :ios, '15.0'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'TelegramOCNumberPluralizationForm'
  spec.header_mappings_dir = 'Core'
  spec.source_files        = 'Core/**/*.{h,hpp,c,cc,cpp,m,mm}'
  spec.public_header_files = 'Core/TelegramOCNumberPluralizationForm.h', 'Core/Upstream/PublicHeaders/**/*.h'
  spec.frameworks          = 'Foundation', 'UIKit'
  spec.dependency 'TelegramOCSupport'
  spec.pod_target_xcconfig = {
    'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/Core" "$(PODS_TARGET_SRCROOT)/Core/Upstream/PublicHeaders"'
  }
end
