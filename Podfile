# Uncomment the next line to define a global platform for your project
platform :ios, '15.0'

target 'Nazooza' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for Nazooza
  pod 'Firebase/Analytics'
  pod 'Firebase/Auth'
  pod 'FirebaseUI/Auth'
  pod 'FirebaseUI/Database'
  pod 'FirebaseUI/Firestore'
  pod 'FirebaseUI/Storage'
  pod 'FirebaseUI/Phone'
  # ⚠️ removed plain 'FirebaseUI' to avoid pulling in Facebook unless you need it
  pod 'Firebase/Firestore'
  pod 'FirebaseFirestoreSwift'
  pod 'ImageSlideshow', '~> 1.8.3'
  pod 'ImageSlideshow/Alamofire'
  pod 'AlamofireImage'
  pod 'INSPhotoGallery'
  pod 'Firebase/Database'
  pod 'Kingfisher'
  pod 'Firebase/Messaging'
  pod 'Firebase/Storage'
  pod 'Firebase/Crashlytics'
  pod 'IQKeyboardManagerSwift'

  post_install do |installer|
    # Set minimum deployment target for all pods
    installer.generated_projects.each do |project|
      project.targets.each do |target|
        target.build_configurations.each do |config|
          config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
        end
      end
    end

    # Remove problematic compiler flags from BoringSSL-GRPC
    installer.pods_project.targets.each do |target|
      if target.name == 'BoringSSL-GRPC'
        target.source_build_phase.files.each do |file|
          if file.settings && file.settings['COMPILER_FLAGS']
            flags = file.settings['COMPILER_FLAGS'].split
            flags.reject! { |flag| flag == '-G' || flag == '-GCC_WARN_INHIBIT_ALL_WARNINGS' }
            file.settings['COMPILER_FLAGS'] = flags.join(' ')
          end
        end
      end
    end

    # ✅ Force all Pods to compile with C++17
    installer.pods_project.targets.each do |target|
      target.build_configurations.each do |config|
        config.build_settings['CLANG_CXX_LANGUAGE_STANDARD'] = 'c++17'
        config.build_settings['CLANG_CXX_LIBRARY'] = 'libc++'
      end
    end
  end

  target 'NazoozaTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'NazoozaUITests' do
    # Pods for testing
  end

end
