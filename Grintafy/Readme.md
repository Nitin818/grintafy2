Bundle Identifier
com.grintafy.player

Apple Developer Account

apples@grintafy.com
@Gotgrinta19

FB
socialmedia@grintafy.com
5GramsofGrinta

Google
Developer@grintafy.com
YEJ&7YuQ2

Note:- Otp go to Hasan's number

//Branch.io right account
<string>applinks:grintafy1.app.link</string>
<string>applinks:grintafy1-alternate.app.link</string>

<string>key_live_egNvGjP918gMy7NzZ3NC2ladDDeXqQzi</string>

old account
<string>applinks:yaue.app.link</string>
<string>applinks:yaue-alternate.app.link</string>

Diawi Account

Hasan@grintafy.com
Grinta@Test

//Admin Panel
https://testadmin.grintafy.com/

3:27
sushant@grintafy.com
sushantatgrintafy
 
Grintafy Bitbucket app password

ATBBSm32GFtZ9jjfVPNvcUnvz2Mr6A4402B5


majdi@grintafy.com
Grintafy@Aadobe




//POD UPGRADE NOTES
Sidemenu pod file is changed in pods

//Comment this function after pod install
override open func pushViewController(_ viewController: UIViewController, animated: Bool) {}


Replace these functions
POD EZswiftextension
    /// EZSE: Converts String to Double
    public func toDouble() -> Double? {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_US")
        if let num = formatter.number(from: self) {
            return num.doubleValue
        } else {
            return nil
        }
    }
    
    /// EZSE: Converts String to Float
    public func toFloat() -> Float? {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_US")
        if let num = formatter.number(from: self) {
            return num.floatValue
        } else {
            return nil
        }
    }


Pod PullToRefreshKit

//No more data = "" set to blank in localization file
noMoreData = "";

TO upload build live steps need to be taken

- Api Constant Change environment to production
- Replace the ipworks3ds_sdk.xcframework with ipworks3ds_sdk_deploy.xcframework and make it embed and signin in general section
- Notification Extension target set development team switch from auto to wildcard 
- Change Go to Pods Grintafy -> Pods-Grintafy-frameworks-> open as source code -> 
if [ -L "${source}" ]; then
    echo "Symlinked..."
    source="$(readlink "${source}")"
fi

Replace this line source="$(readlink "${source}")" with source="$(readlink -f "${source}")"
