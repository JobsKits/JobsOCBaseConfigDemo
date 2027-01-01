Pod::Spec.new do |spec|
  spec.name = 'JobsOCEditableList'
  spec.version = '1.0.0'
  spec.summary = 'Configurable UIKit table and collection editing.'
  spec.homepage = 'https://github.com/JobsKits'
  spec.license = { :type => 'MIT' }
  spec.author = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform = :ios, '16.6'
  spec.requires_arc = true
  spec.source = { :path => '.' }
  spec.source_files = ['JobsOCEditableList.h', 'Core/**/*.{h,m}']
  spec.public_header_files = ['JobsOCEditableList.h', 'Core/JobsOCListItem/*.h', 'Core/JobsOCListAction/*.h',
                              'Core/JobsOCEditableListModel/*.h', 'Core/JobsOCEditableListView/*.h']
  spec.frameworks = ['UIKit']
  spec.dependency 'Masonry'
  spec.dependency 'JobsOCListCellSwipeActions'
  spec.dependency 'JobsOCListCellContextMenu'
  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*.{h,m}'
    test_spec.frameworks = 'XCTest'
    test_spec.requires_app_host = true
  end
end
