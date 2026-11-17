//
//  MKMTManDownController.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKMTManDownController.h"

#import "MKMTManDownDataModel.h"

@implementation MKMTManDownController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMTManDownDataModel alloc] init];
    }
    return self;
}

@end
