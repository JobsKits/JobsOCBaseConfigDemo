Pod::Spec.new do |spec|
  spec.name             = 'JobsObjectBox'
  spec.version          = '1.0.0'
  spec.summary          = 'ObjectBox persistence bridge for the Jobs Objective-C demo.'
  spec.homepage         = 'https://github.com/JobsKits/JobsOCBaseConfigDemo'
  spec.license          = { :type => 'MIT' }
  spec.author           = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform         = :ios, '16.6'
  spec.source           = { :path => '.' }
  spec.swift_version    = '6.0'
  spec.static_framework = true
  spec.source_files     = 'Core/**/*.swift'
  spec.preserve_paths   = 'Core/model-ObjectBoxDemo.json'
  spec.dependency 'ObjectBox'

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.swift'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
