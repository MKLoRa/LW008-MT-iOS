//
//  MKMTBleFixController.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2022/3/16.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKMTBleFixController.h"
#import "MKFilterBleFixController.h"
#import "MKMTBleFixDataModel.h"

@implementation MKMTBleFixController

- (instancetype)init {
    MKMTBleFixDataModel *model = [[MKMTBleFixDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
