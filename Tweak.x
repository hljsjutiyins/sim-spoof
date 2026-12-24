#import <Foundation/Foundation.h>
#import <CoreTelephony/CTCarrier.h>
#import <CoreTelephony/CTTelephonyNetworkInfo.h>

%hook CTCarrier
- (NSString *)carrierName { return @"Verizon"; }
- (NSString *)mobileCountryCode { return @"310"; }
- (NSString *)mobileNetworkCode { return @"004"; }
- (NSString *)isoCountryCode { return @"us"; }
- (BOOL)allowsVOIP { return YES; }
%end

%hook CTTelephonyNetworkInfo
- (CTCarrier *)subscriberCellularProvider { return %orig; }
%end

%hook NSLocale
+ (NSLocale *)currentLocale { return [NSLocale localeWithLocaleIdentifier:@"en_US"]; }
+ (NSLocale *)systemLocale { return [NSLocale localeWithLocaleIdentifier:@"en_US"]; }
%end

%hook NSTimeZone
+ (NSTimeZone *)systemTimeZone { return [NSTimeZone timeZoneWithName:@"America/New_York"]; }
+ (NSTimeZone *)localTimeZone { return [NSTimeZone timeZoneWithName:@"America/New_York"]; }
+ (NSTimeZone *)defaultTimeZone { return [NSTimeZone timeZoneWithName:@"America/New_York"]; }
%end
