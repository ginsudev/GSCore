//
//  _FBSSystemService.m
//  GSCore
//
//  Created by Noah Little on 18/4/2023.
//

#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#include "FBSSystemService.h"

#pragma clang diagnostic ignored "-Wincomplete-implementation"
@implementation GSCSBSRelaunchAction

+ (instancetype)actionWithReason:(NSString *)reason options:(SBSRelaunchActionOptions)options targetURL:(NSURL *)url {
    return [objc_getClass("SBSRelaunchAction") actionWithReason:reason options:options targetURL:url];
}

@end

@implementation GSCFBSSystemService

+ (instancetype)sharedService {
    return [objc_getClass("FBSSystemService") sharedService];
}

@end
