require_relative 'JobsPodspecKit'

Pod::Spec.new do |spec|

  support_context = JobsPodspecKitForJobsBlock.build_support_context(
    podspec_dir: File.expand_path(File.dirname(__FILE__)),
    support_dir: 'Support',
    support_dependencies: []
  )

  spec.name             = 'JobsBlock'
  spec.version          = '1.0.4'
  spec.summary          = 'Objective-C block type definitions for Jobs projects.'
  spec.description      = <<-DESC
JobsBlock is a header-only Objective-C definitions library containing common block typedefs,
business block typedefs, parameterized block macro helpers, and centralized forward declarations used across Jobs projects.
UIKit maker callbacks and UIView animation / transition signatures are centralized here as well.
  DESC

  spec.homepage         = 'https://example.local/JobsBlock'
  spec.license          = { :type => 'MIT', :file => 'LICENSE' }
  spec.author           = { 'Jobs' => 'lg295060456@gmail.com' }

  spec.platform         = :ios, '12.0'
  spec.requires_arc     = true
  spec.source           = { :path => '.' }

  spec.resources = 'Resource/**/*.{png,jpg,jpeg,gif,webp,svg,pdf,json,plist,bundle,xib,nib,storyboard,xcassets,strings,stringsdict,ttf,otf,mp3,mp4,wav,caf,aiff}'

  spec.frameworks = [
    'Foundation',
    'UIKit',
    'CoreMotion',
    'MessageUI',
    'WebKit',
    'QuartzCore',
    'Metal',
    'PDFKit',
    'UserNotifications',
    'Photos',
    'JavaScriptCore',
    'NetworkExtension',
    'MapKit'
  ]

  spec.dependency 'SDWebImage'

  JobsPodspecKitForJobsBlock.add_support_subspec(spec, support_context)

  spec.source_files = [
    'JobsBlock.h',
    'JobsBlockDef.h',
    'JobsBlockHeader.h',
    'Core/**/*.{h,m,mm}'
  ]

  spec.public_header_files = [
    'JobsBlock.h',
    'JobsBlockDef.h',
    'JobsBlockHeader.h',
    'Core/**/*.h'
  ]

  # 支持 #import <JobsBlock/xxx.h>
  # 不再使用 Core subspec，避免 Pods 工程里出现 JobsBlock/Core/Core 的双层 Core 结构。
  spec.header_dir = 'JobsBlock'

  JobsPodspecKitForJobsBlock.apply_standard_exclude_files(spec)

  JobsPodspecKitForJobsBlock.apply_standard_xcconfig(
    spec,
    pod_target_xcconfig: {
      'DEFINES_MODULE' => 'YES',
      'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
    },
    user_target_xcconfig: {
      'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
    }
  )

  spec.exclude_files = Array(spec.attributes_hash['exclude_files']) + ['Resource/icon.png']
  spec.preserve_paths = Array(spec.attributes_hash['preserve_paths']) + ['Resource/icon.png']

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
