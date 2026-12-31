# Template: 1.0.0, https://github.com/teko-vn and https://api.github.com/repos/teko-vn/Specs-ios/releases/assets/976698490 are filled in at release time (see README.md).
Pod::Spec.new do |s|
  s.name             = 'zpdk'
  s.version          = '1.0.0'
  s.summary          = 'ZaloPay SDK'

  s.description      = <<-DESC
ZaloPay SDK, prebuilt by the vendor. The simulator slice is a stub: it links, but it never pays.
                       DESC

  s.homepage         = 'https://github.com/teko-vn/Specs-ios.git'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { '$(git config user.name)' => '$(git config user.email)' }
  s.source           = {
                         :http => 'https://api.github.com/repos/teko-vn/Specs-ios/releases/assets/976698490',
                         :type => 'zip',
                         :headers => [
                           'Authorization: token ' + ENV['GITHUB_USER_TOKEN'],
                           'Accept: application/octet-stream'
                         ]
                       }

  s.ios.deployment_target = '15.0'

  s.vendored_frameworks = 'zpdk.xcframework'
end
