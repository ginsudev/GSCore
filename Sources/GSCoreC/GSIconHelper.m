//
//  GSIconHelper.m
//  GSCore
//
//  Created by Noah Little on 23/8/2026.
//

#include "GSIconHelper.h"
#import <objc/runtime.h>

UIImage *GSCoreIconForBundleIdentifier(NSString *bundleIdentifier, CGSize size, CGFloat scale) {
    if (@available(iOS 15.0, *)) {
        // ISBundleIdentifierIcon (and ISIconManager) are local symbols in IconServices —
        // not exported — so they must be looked up at runtime instead of referenced
        // directly, otherwise dyld fails with "Symbol not found" at load time.
        Class iconClass = NSClassFromString(@"ISBundleIdentifierIcon");
        Class descriptorClass = NSClassFromString(@"ISImageDescriptor");
        if (!iconClass || !descriptorClass) return nil;
        
        ISBundleIdentifierIcon *icon = (ISBundleIdentifierIcon *)[iconClass alloc];
        icon = [icon initWithBundleIdentifier:bundleIdentifier];
        if (!icon) return nil;
        
        ISImageDescriptor *descriptor = (ISImageDescriptor *)[descriptorClass alloc];
        descriptor = [descriptor initWithSize:size scale:scale];
        
        id imageObject = [icon prepareImageForDescriptor:descriptor];
        if (!imageObject) return nil;
        UIImage *bridge = (UIImage *)imageObject; // IF*Image responds to -CGImage and -scale
        CGImageRef cgImage = bridge.CGImage;
        if (!cgImage) return nil;
        return [UIImage imageWithCGImage:cgImage scale:bridge.scale orientation:UIImageOrientationUp];
    } else {
        // Older iOS use SpringBoard API because IconServices does not exist.
        struct SBIconImageInfo info = { size, scale, 12.0 };
        SBIconModel *model = [[SBIconController sharedInstanceIfExists] model];
        SBIcon *icon = [model expectedIconForDisplayIdentifier:bundleIdentifier];
        UIImage *iconImage = [icon generateIconImageWithInfo:info];
        return iconImage;
    }
}
