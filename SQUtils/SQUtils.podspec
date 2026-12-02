#
# Be sure to run `pod lib lint SQUtils.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'SQUtils'
  s.version          = '0.4.6'
  s.summary          = '基础UI,功能组件'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'http://git2.superboss.cc/erp-pda-ios-components/squtils.git'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { '黄双全' => 'jueer.hsq@raycloud.com' }
  s.source           = { :git => 'https://gitee.com/butry/squtils.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '9.0'

  
  
#  s.source_files = 'SQUtils/Classes/**/*.{h,m}'
  
  #暴露在最外面的类
  s.source_files = 'SQUtils/Classes/SQMacroFile.h'
  
  #bases文件夹
  s.subspec 'Bases' do |ss|
    ss.subspec 'BaseController' do |sss|
      sss.source_files = 'SQUtils/Classes/Bases/BaseController/**/*'
    end
    ss.subspec 'BaseModel' do |sss|
      sss.source_files = 'SQUtils/Classes/Bases/BaseModel/**/*'
    end
    ss.subspec 'BaseView' do |sss|
      sss.source_files = 'SQUtils/Classes/Bases/BaseView/**/*'
    end
  end
  
  #Categories文件夹
  s.subspec 'Categories' do |ss|
    ss.source_files = 'SQUtils/Classes/Categories/**/*'
  end
  
  #Tools文件夹
  s.subspec 'Tools' do |ss|
    ss.source_files = 'SQUtils/Classes/Tools/**/*'
  end
  
  #Views文件夹
  s.subspec 'Views' do |ss|
    ss.subspec 'SQAlertAndSheet' do |sss|
      sss.source_files = 'SQUtils/Classes/Views/SQAlertAndSheet/**/*'
    end
    ss.subspec 'SQDatePickerView' do |sss|
      sss.source_files = 'SQUtils/Classes/Views/SQDatePickerView/**/*'
    end
    ss.subspec 'YYWebImage' do |sss|
      sss.source_files = 'SQUtils/Classes/Views/YYWebImage/**/*'
    end
    ss.subspec 'SQAsyncDraw' do |sss|
      sss.source_files = 'SQUtils/Classes/Views/SQAsyncDraw/**/*'
    end
  end
  
  
  
  # s.resource_bundles = {
  #   'SQUtils' => ['SQUtils/Assets/*.png']
  # }

  # s.public_header_files = 'Pod/Classes/**/*.h'
  # s.frameworks = 'UIKit', 'MapKit'
  # s.dependency 'AFNetworking', '~> 2.3'
end
