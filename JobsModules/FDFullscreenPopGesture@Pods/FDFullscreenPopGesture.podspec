require_relative 'JobsPodspecKit'

Pod::Spec.new do |spec|
  support_context = JobsPodspecKitForFDFullscreenPopGesture.build_support_context(
    podspec_dir: File.expand_path(File.dirname(__FILE__)),
    support_dir: 'Support',
    support_dependencies: []
  )

  spec.name             = 'FDFullscreenPopGesture'
  spec.version          = '1.0.0'
  spec.summary          = 'Objective-C fullscreen pop gesture components for Jobs projects.'
  spec.description      = <<-DESC
FDFullscreenPopGesture is a local Objective-C gesture component library that provides
fullscreen pop gesture support for UINavigationController and simultaneous gesture
handling support for UIScrollView.
  DESC

  spec.homepage         = 'https://example.local/FDFullscreenPopGesture'
  spec.license          = { :type => 'MIT', :file => 'LICENSE' }
  spec.author           = { 'Jobs' => 'lg295060456@gmail.com' }

  spec.platform         = :ios, '12.0'
  spec.requires_arc     = true
  spec.source           = { :path => '.' }

  spec.frameworks       = ['UIKit']

  spec.dependency 'JobsOCDefs'
  spec.dependency 'JobsBlock'


  JobsPodspecKitForFDFullscreenPopGesture.add_support_subspec(spec, support_context)

  spec.source_files = [
    'FDFullscreenPopGesture.h',
    'Core/**/*.{h,m,mm}'
  ]
  spec.public_header_files = [
    'FDFullscreenPopGesture.h',
    'Core/**/*.h'
  ]
  spec.header_dir = 'FDFullscreenPopGesture'


  JobsPodspecKitForFDFullscreenPopGesture.apply_standard_exclude_files(spec)
  JobsPodspecKitForFDFullscreenPopGesture.apply_standard_xcconfig(spec)
  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
