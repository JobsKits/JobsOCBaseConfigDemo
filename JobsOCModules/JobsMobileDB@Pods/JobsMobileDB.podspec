require_relative 'JobsPodspecKit'

Pod::Spec.new do |spec|
  spec.name = 'JobsMobileDB'
  spec.version = '0.1.0-dev'
  spec.summary = 'JobsMobileDB 跨端移动数据库靶场'
  spec.description = '使用独立的演示库验证离线待发、重启恢复、回执重投、分页和事务回滚。'
  spec.homepage = 'https://github.com/JobsKits/JobsIM'
  spec.license = { :type => 'Apache-2.0', :file => 'LICENSE' }
  spec.author = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform = :ios, '13.0'
  spec.requires_arc = true
  spec.source = { :path => '.' }
  spec.static_framework = true

  spec.source_files = 'JobsMobileDB.h', 'Core/**/*.{h,m}'
  spec.public_header_files = 'JobsMobileDB.h', 'Core/**/*.h'
  spec.vendored_frameworks = 'Frameworks/JobsMobileDBCore.xcframework'
  spec.frameworks = ['Foundation']
  spec.libraries = ['c++']

  JobsPodspecKitForJobsMobileDB.apply_standard_exclude_files(spec)
  JobsPodspecKitForJobsMobileDB.apply_standard_xcconfig(
    spec,
    pod_target_xcconfig: JobsPodspecKitForJobsMobileDB.standard_pod_target_xcconfig.merge(
      'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/Core/**"'
    )
  )

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
