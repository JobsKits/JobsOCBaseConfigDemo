Pod::Spec.new do |spec|
  spec.name                = 'JobsOCMediaSourceSheet'
  spec.version             = '1.0.0'
  spec.summary             = 'An accessible library and camera source sheet for UIKit.'
  spec.homepage            = 'https://github.com/JobsKits'
  spec.license             = { :type => 'MIT' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '16.6'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'JobsOCMediaSourceSheet'
  spec.source_files        = ['JobsOCMediaSourceSheet.h', 'Core/**/*.{h,m}']
  spec.public_header_files = ['JobsOCMediaSourceSheet.h', 'Core/**/*.h']
  spec.frameworks          = ['UIKit']
  spec.dependency 'Masonry'

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
