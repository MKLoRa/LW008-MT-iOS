//
//  MKMTFilterByRawDataController.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2022/3/18.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKMTFilterByRawDataController.h"
#import "MKFilterByRawDataController.h"
#import "MKMTFilterByRawDataModel.h"

@implementation MKMTFilterByRawDataController

- (instancetype)init {
    MKMTFilterByRawDataModel *model = [[MKMTFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
