//
//  GSIconHelper.h
//  GSCore
//
//  Created by Noah Little on 23/8/2026.
//

#ifndef GSIconHelper_h
#define GSIconHelper_h

#import <UIKit/UIKit.h>

@interface ISImageDescriptor : NSObject <NSCopying>
- (instancetype)initWithSize:(CGSize)size scale:(CGFloat)scale;
@end

@interface ISIcon : NSObject
- (id)prepareImageForDescriptor:(ISImageDescriptor *)descriptor;
@end

@interface ISBundleIdentifierIcon : ISIcon
- (instancetype)initWithBundleIdentifier:(NSString *)bundleIdentifier;
@end

// ISBundleIdentifierIcon is a local (non-exported) class symbol in IconServices,
// so it's resolved at runtime in GSIconHelper.m rather than referenced directly.
UIImage *GSCoreIconForBundleIdentifier(NSString *bundleIdentifier, CGSize size, CGFloat scale);

#endif /* GSIconHelper_h */
