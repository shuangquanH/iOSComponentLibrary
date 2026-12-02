#
# Be sure to run `pod lib lint SQCameraTool.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'SQCameraTool'
  s.version          = '0.2.1'
  s.summary          = '摄像头相关组件'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'http://git2.superboss.cc/erp-pda-ios-components/sqcameratool.git'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { '黄双全' => 'jueer.hsq@raycloud.com' }
  s.source           = { :git => 'http://git2.superboss.cc/erp-pda-ios-components/sqcameratool.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '9.0'

  s.source_files = 'SQCameraTool/Classes/SWQRCodeViewController.{h,m}'
  
  
  s.subspec 'Config' do |ss|
      ss.source_files = 'SQCameraTool/Classes/Config/**/*'
  end
  
  s.subspec 'View' do |ss|
      ss.source_files = 'SQCameraTool/Classes/View/**/*'
  end
  
  s.subspec 'LBXZXing' do |ss|
      ss.source_files = 'SQCameraTool/Classes/LBXZXing/**/*'
  end
  
  s.resource     = 'SQCameraTool/Classes/SWQRCode.bundle'
  
  # s.dependency 'ScanKitFrameWork'

end
