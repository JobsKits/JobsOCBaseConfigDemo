Pod::Spec.new do |spec|
  spec.name                = 'JobsAsyncMediaGrid'
  spec.version             = '0.1.0'
  spec.summary             = 'JobsAsyncUIKit thumbnails for the editable Jobs media grid.'
  spec.homepage            = 'https://github.com/JobsKits/JobsBaseConfig'
  spec.license             = { :type => 'MIT', :file => '../../LICENSE' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '16.6'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'JobsAsyncMediaGrid'
  spec.source_files        = ['JobsAsyncMediaGrid.h', 'Core/**/*.{h,m}']
  spec.public_header_files = ['JobsAsyncMediaGrid.h', 'Core/**/*.h']
  spec.frameworks          = ['UIKit']
  spec.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  spec.dependency 'JobsMediaGrid'
  spec.dependency 'JobsAsyncUIKit'

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.m'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
