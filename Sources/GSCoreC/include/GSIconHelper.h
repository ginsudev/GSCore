//
//  GSIconHelper.h
//  GSCore
//
//  Created by Noah Little on 23/8/2026.
//

#ifndef GSIconHelper_h
#define GSIconHelper_h

#import <UIKit/UIKit.h>

UIImage *GSCoreIconForBundleIdentifier(NSString *bundleIdentifier, CGSize size, CGFloat scale);

@interface ISImage : NSObject
@property (readonly) double scale;
-(CGImageRef)CGImage;
@end

// MARK: iOS 15+

@interface ISImageDescriptor : NSObject <NSCopying>
- (instancetype)initWithSize:(CGSize)size scale:(CGFloat)scale;
@end

@interface ISIcon : NSObject
- (ISImage *)prepareImageForDescriptor:(ISImageDescriptor *)descriptor API_AVAILABLE(ios(15));
- (ISImage *)imageForSize:(CGSize)arg1 scale:(double)arg2;
@end

@interface ISBundleIdentifierIcon : ISIcon
- (instancetype)initWithBundleIdentifier:(NSString *)bundleIdentifier;
@end

// MARK: iOS 14+

@interface ISIconFactory : ISIcon
-(instancetype)initWithBundleIdentifier:(id)arg1;
@end

#endif /* GSIconHelper_h */
