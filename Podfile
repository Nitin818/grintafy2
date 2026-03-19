# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'
target 'GrintafyNotificationService' do
  use_frameworks!
  pod 'GoogleUtilities'
  pod 'Firebase/Messaging'
end

target 'Grintafy' do
  
  # Comment the next line if you're not using Swift and don't want to use dynamic frameworks
  use_frameworks!
  
  # Pods for Grintafy
#  pod 'ACFloatingTextfield-Swift', '~> 1.5'
  pod 'IQKeyboardManagerSwift'
  #  pod 'EZSwiftExtensions' #swift 4.0
  pod 'EZSwiftExtensions', :git => 'https://github.com/ceeyang/EZSwiftExtensions.git', :branch => 'Swift5.0'
  #  pod 'RangeSeekSlider'
  pod 'Alamofire'
  pod 'SDWebImage'
  pod 'SwiftyJSON', '4.2.0'
  pod 'ObjectMapper' #swift 4.2
  pod 'IBAnimatable'
  pod 'ZIPFoundation'
#  pod 'AHKActionSheet'
  pod 'DropDown', '2.3.4'
  pod 'AAPickerView'
  pod 'EBCardCollectionViewLayout'
  pod 'GoogleMaps'
  pod 'GooglePlaces'
#  pod 'GooglePlacePicker'
  pod 'PullToRefreshKit'
  pod 'MXSegmentedPager', '~> 3.3.0'
  pod 'EasyTipView', '~> 2.0.4'
  pod 'Firebase/Core'
  pod 'Firebase/Messaging'
  pod 'Firebase/Crashlytics'
  pod 'Firebase/Analytics'
  pod 'Firebase/Auth'
#  pod 'Branch'
 pod 'BranchSDK'
  pod 'MBCircularProgressBar'
  pod 'R.swift'
  pod 'Socket.IO-Client-Swift', '~> 12.0.0'
  pod 'ActiveLabel' #swift 4.2
  pod 'FBSDKCoreKit', '~> 9.0.1'
  pod 'Charts', '~> 4.1.0'
  pod 'SquareMosaicLayout', '4.1.1'
  pod 'AppsFlyerFramework'
  pod 'FaveButton'
  pod 'ProgressHUD'
  pod 'RxTheme', '~> 5.0'
  pod 'FBSDKLoginKit', '~> 9.0.1'
  pod 'TinyConstraints', '~> 4.0.0'
  pod 'GoogleSignIn'
  pod 'LGSideMenuController'
  pod 'SideMenu'
  pod 'Cosmos', '~> 23.0'
  pod 'Firebase/Performance'
  pod 'GoogleUtilities'
  pod "ASPVideoPlayer"
#  pod 'MapboxMaps', '10.10.1'
  pod 'PhoneNumberKit', '~> 3.6'
  pod 'FirebaseAppCheck'
  pod 'PromisesObjC'
  pod 'VideoTrim'
  pod 'BottomSheet', :git => 'https://github.com/joomcode/BottomSheet'
  pod 'SwiftEntryKit'
  pod "ESPullToRefresh"
  pod 'PullUpController'
  pod 'Adjust'
#  pod 'GTMSessionFetcher/Core', '~> 1.7'

#  pod 'OTPFieldView'

   pod 'GSPlayer'
  
end

#post_install do |installer|
#  installer.pods_project.build_configurations.each do |config|
#    config.build_settings.delete('CODE_SIGNING_ALLOWED')
#    config.build_settings.delete('CODE_SIGNING_REQUIRED')
#  end
#  installer.analysis_result.specifications.each do |s|
#    s.swift_version = '4.2' unless s.swift_version
#  end
#end

post_install do |installer|
    installer.generated_projects.each do |project|
          project.targets.each do |target|
              target.build_configurations.each do |config|
                  config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
                  config.build_settings['ONLY_ACTIVE_ARCH'] = 'NO'
               end
          end
   end
end

#post_install do |installer|
#  installer.pods_project.targets.each do |target|
#    target.build_configurations.each do |config|
#      config.build_settings['EXPANDED_CODE_SIGN_IDENTITY'] = ""
#      config.build_settings['CODE_SIGNING_REQUIRED'] = "NO"
#      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '11.0'
#      config.build_settings['CODE_SIGNING_ALLOWED'] = "NO"
#      config.build_settings["EXCLUDED_ARCHS[sdk=iphonesimulator*]"] = "arm64"
#    end
#  end
#end
