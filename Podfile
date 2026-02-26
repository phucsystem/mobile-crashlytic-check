platform :ios, '16.0'

target 'CrashlyticsCheck' do
  use_frameworks!

  pod 'DatadogCore'
  pod 'DatadogRUM'
  pod 'DatadogCrashReporting'
  pod 'DatadogLogs'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'
    end
  end
end
