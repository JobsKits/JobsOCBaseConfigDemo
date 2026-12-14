Pod::Spec.new do |spec|
  spec.name                = 'JobsOCAvatarHistory'
  spec.version             = '1.0.0'
  spec.summary             = 'Stretching table avatar header with accessible history navigation.'
  spec.homepage            = 'https://github.com/JobsKits'
  spec.license             = { :type => 'MIT' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '16.6'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'JobsOCAvatarHistory'
  spec.source_files        = ['JobsOCAvatarHistory.h', 'Core/**/*.{h,m}']
  spec.public_header_files = ['JobsOCAvatarHistory.h', 'Core/**/*.h']
  spec.frameworks          = ['UIKit', 'AVFoundation', 'AudioToolbox']
  spec.dependency 'JobsOCTimer'
  spec.dependency 'JobsOCMediaSourceSheet'
  spec.dependency 'Masonry'
  spec.dependency 'ZFPlayer/AVPlayer'

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
