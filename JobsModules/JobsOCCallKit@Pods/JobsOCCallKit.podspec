require_relative 'JobsPodspecKit'

Pod::Spec.new do |spec|
  spec.name                = 'JobsOCCallKit'
  spec.version             = '1.0.0'
  spec.summary             = 'Incoming VoIP call reporting and system call actions for Objective-C hosts.'
  spec.homepage            = 'https://github.com/JobsKits'
  spec.license             = { :type => 'MIT', :file => 'LICENSE' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '16.6'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'JobsOCCallKit'
  spec.source_files        = ['JobsOCCallKit.h', 'Core/**/*.{h,m}']
  spec.public_header_files = ['JobsOCCallKit.h', 'Core/**/*.h']
  spec.frameworks          = ['CallKit', 'PushKit', 'AVFoundation']
  spec.dependency 'JobsOCDefs'
  spec.dependency 'JobsBlock'
  JobsPodspecKitForJobsOCCallKit.apply_standard_exclude_files(spec)
  JobsPodspecKitForJobsOCCallKit.apply_standard_xcconfig(spec)
  spec.exclude_files = Array(spec.attributes_hash['exclude_files']).reject { |path| path.include?('Tests/') }
  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
