#import "RateApp.h"
#import <React/RCTBridgeModule.h>
#import <StoreKit/StoreKit.h>
#import <UIKit/UIKit.h>

static NSString *const kNoActiveSceneError = @"no_active_scene";
static NSString *const kUnsupportedPlatformError = @"unsupported_platform";

@implementation RateApp

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
  return std::make_shared<facebook::react::NativeRateAppSpecJSI>(params);
}

+ (NSString *)moduleName
{
  return @"RateApp";
}

- (void)requestReview:(RCTPromiseResolveBlock)resolve reject:(RCTPromiseRejectBlock)reject
{
  dispatch_async(dispatch_get_main_queue(), ^{
    UIWindowScene *scene = [RateApp findActiveScene];
    if (scene == nil) {
      reject(kNoActiveSceneError, @"No active scene found", nil);
      return;
    }

    // AppStore.requestReview(in:) is Swift-only (StoreKit 2). Kept in
    // Objective-C so the module stays single-language for Swift Package
    // Manager; this API is deprecated since iOS 18 but still available.
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
    [SKStoreReviewController requestReviewInScene:scene];
#pragma clang diagnostic pop
    resolve(@YES);
  });
}

- (void)requestReviewAppGallery:(RCTPromiseResolveBlock)resolve reject:(RCTPromiseRejectBlock)reject
{
  reject(kUnsupportedPlatformError, @"App Gallery reviews are not supported on iOS", nil);
}

- (void)requestReviewGalaxyStore:(NSString *)packageName
                        resolve:(RCTPromiseResolveBlock)resolve
                         reject:(RCTPromiseRejectBlock)reject
{
  reject(kUnsupportedPlatformError, @"Galaxy Store reviews are not supported on iOS", nil);
}

+ (UIWindowScene *)findActiveScene
{
  for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
    if ([scene isKindOfClass:[UIWindowScene class]] &&
        scene.activationState == UISceneActivationStateForegroundActive) {
      return (UIWindowScene *)scene;
    }
  }
  return nil;
}

@end
