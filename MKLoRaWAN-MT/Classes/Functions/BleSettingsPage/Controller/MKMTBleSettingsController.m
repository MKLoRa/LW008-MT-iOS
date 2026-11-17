//
//  MKMTBleSettingsController.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2022/6/11.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKMTBleSettingsController.h"

#import "MKMTBleSettingsModel.h"

@interface MKLoRaBleSettingsController (MKSuperCall)
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section;
@end

@implementation MKMTBleSettingsController

- (instancetype)init {
    if (self = [super init]) {
        MKMTBleSettingsModel *model = [[MKMTBleSettingsModel alloc] init];
        model.settingsController = self;
        self.protocol = model;
    }
    return self;
}

#pragma mark - UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        //本模块不支持 ADV Interval
        return 1;
    }
    if (section == 2) {
        //本模块不支持 Beacon Mode
        return 0;
    }
    return [super tableView:tableView numberOfRowsInSection:section];
}

@end
