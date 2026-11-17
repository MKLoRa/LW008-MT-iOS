//
//  MKMTAxisSettingController.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKMTAxisSettingController.h"

#import "MKMTAxisSettingDataModel.h"

@implementation MKMTAxisSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMTAxisSettingDataModel alloc] init];
    }
    return self;
}

@end
