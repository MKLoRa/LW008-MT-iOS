//
//  MKMTVibrationController.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKMTVibrationController.h"

#import "MKMTVibrationDataModel.h"

@implementation MKMTVibrationController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMTVibrationDataModel alloc] init];
    }
    return self;
}

@end
