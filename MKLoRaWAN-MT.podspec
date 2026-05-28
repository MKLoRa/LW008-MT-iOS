Pod::Spec.new do |s|
  s.name             = 'MKLoRaWAN-MT'
  s.version          = '0.0.5'
  s.summary          = 'LW008-MT.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/MKLoRa/LW008-MT-iOS'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'aadyx2007@163.com' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/MKLoRa/LW008-MT-iOS.git', :tag => s.version.to_s }
  s.ios.deployment_target = '14.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKLoRaWAN-MT' => ['MKLoRaWAN-MT/Assets/*.png']
  }
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKLoRaWAN-MT/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'CTMediator'
  end
  
  # ========== 数据库层 ==========
  s.subspec 'DatabaseManager' do |ss|
    ss.source_files = 'MKLoRaWAN-MT/Classes/DatabaseManager/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'FMDB'
  end
  
  # ========== SDK 层 ==========
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKLoRaWAN-MT/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
  end
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKLoRaWAN-MT/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKLoRaWAN-MT/Functions'
  end
  
  # ========== 连接模块 ==========
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKLoRaWAN-MT/Classes/ConnectModule/**/*.{h,m}'
    ss.dependency 'MKLoRaWAN-MT/SDK'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== 扩展工具层 ==========
  s.subspec 'Expand' do |ss|
    ss.source_files = 'MKLoRaWAN-MT/Classes/Expand/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
  end
  
  # ========== 登录管理 ==========
  s.subspec 'LoginManager' do |ss|
    ss.source_files = 'MKLoRaWAN-MT/Classes/LoginManager/**/*.{h,m}'
    ss.dependency 'MKIotCloudManager'
  end
  
  # ========== 完整功能层（包含所有页面）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKLoRaWAN-MT/Classes/Functions/**/*.{h,m}'
    
    # 模块内依赖
    ss.dependency 'MKLoRaWAN-MT/SDK'
    ss.dependency 'MKLoRaWAN-MT/DatabaseManager'
    ss.dependency 'MKLoRaWAN-MT/CTMediator'
    ss.dependency 'MKLoRaWAN-MT/ConnectModule'
    ss.dependency 'MKLoRaWAN-MT/Expand'
    ss.dependency 'MKLoRaWAN-MT/LoginManager'
    
    # 公共依赖
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'iOSDFULibrary', '4.13.0'
  end
  
end
