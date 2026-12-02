#
# Be sure to run `pod lib lint SQPhotoAlbum.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
    s.name             = 'SQPhotoAlbum'
    s.version          = '0.1.4'
    s.summary          = '高性能\低功耗\面向对象即用即销\图片选择器'
    
    # This description is used to generate tags and improve search results.
    #   * Think: What does it do? Why did you write it? What is the focus?
    #   * Try to keep it short, snappy and to the point.
    #   * Write the description between the DESC delimiters below.
    #   * Finally, don't worry about the indent, CocoaPods strips it!
    
    s.description      = <<-DESC
    TODO: Add long description of the pod here.
    DESC
    
    s.homepage         = 'http://git2.superboss.cc/erp-pda-ios-components'
    # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
    s.license          = { :type => 'MIT', :file => 'LICENSE' }
    s.author           = { '黄双全' => 'jueer.hsq@raycloud.com' }
    s.source           = { :git => 'http://git2.superboss.cc/erp-pda-ios-components/sqphotoalbum.git', :tag => s.version.to_s }
    # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'
    
    s.ios.deployment_target = '9.0'
    
    s.source_files = 'SQPhotoAlbum/Classes/*'
    s.resource     = 'SQPhotoAlbum/Assets/SQPhotoAlbum.bundle'
    
    s.subspec 'Services' do |ss|
        ss.source_files = 'SQPhotoAlbum/Classes/Services/*'
    end
    
    s.subspec 'Views' do |ss|
        ss.source_files = 'SQPhotoAlbum/Classes/Views/*'
        
        ss.subspec 'Controller' do |cc|
            cc.source_files = 'SQPhotoAlbum/Classes/Views/Controller/*'
        end
        
        ss.subspec 'View' do |vv|
            vv.source_files = 'SQPhotoAlbum/Classes/Views/View/*'
        end
    end
    
end
