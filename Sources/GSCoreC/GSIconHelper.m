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
        Class iconClass = objc_getClass("ISBundleIdentifierIcon");
        Class descriptorClass = objc_getClass("ISImageDescriptor");
        if (!iconClass || !descriptorClass) return nil;
        
        ISBundleIdentifierIcon *icon = (ISBundleIdentifierIcon *)[iconClass alloc];
        icon = [icon initWithBundleIdentifier:bundleIdentifier];
        if (!icon) return nil;
        
        ISImageDescriptor *descriptor = (ISImageDescriptor *)[descriptorClass alloc];
        descriptor = [descriptor initWithSize:size scale:scale];
        
        ISImage *image = [icon prepareImageForDescriptor:descriptor];
        if (!image) return nil;
        
        CGImageRef cgImage = image.CGImage;
        if (!cgImage) return nil;
        
        return [UIImage imageWithCGImage:cgImage scale:image.scale orientation:UIImageOrientationUp];
    } else {
        Class iconFactoryClass = objc_getClass("ISIconFactory");
        
        ISIconFactory *icon = (ISIconFactory *)[iconFactoryClass alloc];
        icon = [icon initWithBundleIdentifier:bundleIdentifier];
        
        ISImage *image = [icon imageForSize:size scale:scale];
        if (!image) return nil;
        
        CGImageRef cgImage = image.CGImage;
        if (!cgImage) return nil;
        
        return [UIImage imageWithCGImage:cgImage scale:image.scale orientation:UIImageOrientationUp];
    }
}
