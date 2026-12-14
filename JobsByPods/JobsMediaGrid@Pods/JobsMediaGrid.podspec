Pod::Spec.new do |spec|
  spec.name                 = 'JobsMediaGrid'
  spec.version              = '0.1.0'
  spec.summary              = 'UIKit media grid with editing and unified full-screen browsing.'
  spec.homepage             = 'https://github.com/JobsKits/JobsBaseConfig'
  spec.license              = { :type => 'MIT', :file => '../../LICENSE' }
  spec.author               = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform             = :ios, '16.6'
  spec.requires_arc         = true
  spec.source               = { :path => '.' }
  spec.header_dir           = 'JobsMediaGrid'
  spec.source_files         = ['JobsMediaGrid.h', 'Core/**/*.{h,m}', 'Support/**/*.{h,m}']
  spec.public_header_files  = ['JobsMediaGrid.h', 'Core/**/*.h']
  spec.private_header_files = 'Support/**/*.h'
  spec.frameworks           = ['UIKit', 'PhotosUI', 'UniformTypeIdentifiers', 'ImageIO', 'AVFoundation']
  spec.pod_target_xcconfig  = { 'DEFINES_MODULE' => 'YES' }
  spec.dependency 'JobsOCMediaSourceSheet'
  spec.dependency 'JobsOCDSL'

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.m'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
