//
//  MKMTAboutController.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2022/3/15.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKMTAboutController.h"

#import "MKMacroDefines.h"

#import "MKMTAboutModel.h"

@implementation MKMTAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMTAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKLoRaWAN-MT", @"MKMTAboutController", @"mt_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKLoRaWAN-MT", @"MKMTAboutController", @"mt_aboutBottomIcon.png");
}

@end
