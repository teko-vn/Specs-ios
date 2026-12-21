Pod::Spec.new do |s|
  s.name             = 'ProxyCoreKit'
  s.version          = '3.3.2'
  s.summary          = 'Zero-cert iOS network debugging SDK with Shake Inspector, HMAC Pairing and Map Local Sync.'
  s.description      = <<-DESC
    ProxyCoreKit intercepts URLSession traffic once started at runtime, without requiring a Root CA or bypassing SSL pinning,
    automatically discovers the ProxyCore Desktop Hub over mDNS/Bonjour or QR (?pk=) with HMAC-SHA256 pairing,
    enforces configurable sensitive-header redaction with raw-value copy, provides an in-app Shake Inspector,
    supports Flutter MethodChannel external flow bridge, and supports real-time Map Local mocking synced from Desktop.
  DESC

  s.homepage         = 'https://github.com/teko-vn/Specs-ios.git'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Nguyen Hoang Anh' => 'nguyenhoanganh806@gmail.com' }
  s.source           = {
                         :http => 'https://api.github.com/repos/teko-vn/Specs-ios/releases/assets/914039879',
                         :type => 'zip',
                         :headers => [
                           'Authorization: token ' + ENV['GITHUB_USER_TOKEN'],
                           'Accept: application/octet-stream'
                         ]
                       }

  s.ios.deployment_target = '15.0'
  s.swift_version         = '6.0'

  s.vendored_frameworks = 'ProxyCoreKit.xcframework'
  s.frameworks          = 'AVFoundation', 'CryptoKit', 'Foundation', 'Network', 'SwiftUI', 'UIKit'
end
