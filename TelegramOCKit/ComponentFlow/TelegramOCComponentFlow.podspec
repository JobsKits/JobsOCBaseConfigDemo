Pod::Spec.new do |spec|
  spec.name                = 'TelegramOCComponentFlow'
  spec.version             = '1.0.0'
  spec.summary             = 'ComponentFlow · Objective-C 原生移植与运行示例'
  spec.homepage            = 'https://github.com/JobsKits/JobsOCBaseConfigDemo'
  spec.license             = { :type => 'GPL-2.0', :file => 'COPYING' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '15.0'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'TelegramOCComponentFlow'
  spec.header_mappings_dir = 'Core'
  spec.source_files        = 'Core/**/*.{h,hpp,c,cc,cpp,m,mm}'
  spec.public_header_files = 'Core/TelegramOCComponentFlow.h', 'Core/ComponentFlowObjC/**/*.h', 'Core/JobsFrameKitObjC/include/*.h'
  spec.frameworks          = 'Foundation', 'UIKit'
  spec.dependency 'TelegramOCSupport'
  spec.pod_target_xcconfig = {
    'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/Core" "$(PODS_TARGET_SRCROOT)/Core/JobsFrameKitObjC/include"'
  }
end
