Pod::Spec.new do |spec|
  spec.name                = 'JobsAsyncUIKit'
  spec.version             = '0.1.0'
  spec.summary             = 'Asynchronous rendering components with UIKit hosts.'
  spec.homepage            = 'https://github.com/JobsKits/JobsBaseConfig'
  spec.license             = { :type => 'MIT', :file => '../../LICENSE' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '16.6'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.source_files        = ['JobsAsyncUIKit.h', 'Core/**/*.{h,m}', 'Support/**/*.{h,m}']
  spec.public_header_files = ['JobsAsyncUIKit.h', 'Core/**/*.h']
  spec.private_header_files = 'Support/**/*.h'
  spec.frameworks          = ['UIKit', 'CoreGraphics', 'CoreText', 'ImageIO']
  spec.pod_target_xcconfig  = { 'DEFINES_MODULE' => 'YES' }

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
