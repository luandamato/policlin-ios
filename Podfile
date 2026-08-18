# Uncomment this line to define a global platform for your project
platform :ios, '16.0'

# Comment this line if you're not using Swift and don't want to use dynamic frameworks
use_frameworks!
inhibit_all_warnings!

source 'https://github.com/CocoaPods/Specs.git'

def myPods
  # Firebase
  pod 'Firebase/Core'
  pod 'Firebase/Messaging'

  # Networking
  pod 'Alamofire', '~> 5.0'
  pod 'Moya/RxSwift', '~> 15.0'
  pod 'RxAlamofire', '~> 6.0'

  # Reactive
  pod 'RxSwift', '~> 6.0'
  pod 'RxCocoa', '~> 6.0'

  # UI
  pod 'NVActivityIndicatorView'
  pod 'SDWebImage', '~> 5.0'
  pod 'ActionSheetPicker-3.0', '~> 2.3'
  pod 'LGSideMenuController'
  pod 'MaterialComponents/TextFields'

  # Máscaras de texto
  pod 'VMaskTextField'
  pod 'TLCustomMask'

  # Google Maps e Places
  pod 'GoogleMaps', '~> 8.0'
  pod 'GooglePlaces', '~> 8.0'
end

target 'Policlin' do
  myPods
end

target 'Policlin DEV' do
  myPods
end

post_install do |installer|
  installer.generated_projects.each do |project|
    project.targets.each do |target|
      target.build_configurations.each do |config|
        config.build_settings["DEVELOPMENT_TEAM"] = "77P7ZBRH25"
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'
      end
    end
  end
end
