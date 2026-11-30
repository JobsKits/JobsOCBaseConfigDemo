Pod::Spec.new do |spec|
  spec.name                = 'JobsContactIndex'
  spec.version             = '1.0.0'
  spec.summary             = 'Reusable alphabetic contact list and touch index for iOS.'
  spec.homepage            = 'https://github.com/JobsKits/JobsBaseConfig'
  spec.license             = { :type => 'Apache-2.0' }
  spec.author              = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform            = :ios, '12.0'
  spec.requires_arc        = true
  spec.source              = { :path => '.' }
  spec.source_files        = ['JobsContactIndex.h', 'Core/**/*.{h,m}']
  spec.public_header_files = ['JobsContactIndex.h', 'Core/**/*.h']
  spec.frameworks          = ['UIKit']
  spec.dependency 'Masonry'
  spec.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
end
