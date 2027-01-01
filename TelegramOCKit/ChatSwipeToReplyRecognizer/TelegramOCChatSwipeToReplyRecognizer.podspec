Pod::Spec.new do |spec|
  spec.name                = 'TelegramOCChatSwipeToReplyRecognizer'
  spec.version             = '1.0.0'
  spec.summary             = 'ChatSwipeToReplyRecognizer · Objective-C 对照示例'
  spec.homepage            = 'https://github.com/JobsKits/JobsOCBaseConfigDemo'
  spec.license             = { :type => 'MIT', :file => 'LICENSE' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '15.0'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'TelegramOCChatSwipeToReplyRecognizer'
  spec.header_mappings_dir = 'Core'
  spec.source_files        = 'Core/**/*.{h,hpp,c,cc,cpp,m,mm}'
  spec.public_header_files = 'Core/TelegramOCChatSwipeToReplyRecognizer.h'
  spec.frameworks          = 'Foundation', 'UIKit'
  spec.dependency 'TelegramOCSupport'
  spec.pod_target_xcconfig = {
    'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/Core"'
  }
end
