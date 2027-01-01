Pod::Spec.new do |spec|
  spec.name                = 'JobsOCVoicePlayback'
  spec.version             = '1.0.0'
  spec.summary             = 'Native voice waveform and playback controls with independent tempo and pitch.'
  spec.homepage            = 'https://github.com/JobsKits'
  spec.license             = { :type => 'MIT' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '16.6'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.header_dir          = 'JobsOCVoicePlayback'
  spec.source_files        = ['JobsOCVoicePlayback.h', 'Core/**/*.{h,m}']
  spec.public_header_files = ['JobsOCVoicePlayback.h', 'Core/**/*.h']
  spec.frameworks          = ['AVFoundation', 'UIKit']
  spec.dependency 'JobsBaseUI'
  spec.dependency 'JobsMakes'
  spec.dependency 'Masonry'
  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
