Pod::Spec.new do |spec|
  spec.name                = 'JobsAvatarInitials'
  spec.version             = '0.1.0'
  spec.summary             = 'Generate an avatar initial and stable background color from a display name.'
  spec.homepage            = 'https://github.com/JobsKits/JobsBaseConfig'
  spec.license             = { :type => 'Apache-2.0' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '12.0'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.source_files        = 'Core/**/*.{h,m}'
  spec.public_header_files = 'Core/**/*.h'
  spec.frameworks          = ['UIKit']

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.m'
    test_spec.frameworks = 'XCTest'
    test_spec.ios.deployment_target = '15.6'
  end
end
