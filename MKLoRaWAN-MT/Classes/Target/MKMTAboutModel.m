//
//  MKMTAboutModel.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2022/3/15.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKMTAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKMTAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW008-MT";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-MT", @"MKMTAboutModel", @"mt_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-MT", @"MKMTAboutModel", @"mt_aboutBottomIcon.png");
}

@end
