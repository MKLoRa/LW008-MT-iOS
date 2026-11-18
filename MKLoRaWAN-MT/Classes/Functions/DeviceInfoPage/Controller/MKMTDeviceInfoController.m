//
//  MKMTDeviceInfoController.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKMTDeviceInfoController.h"

#import "MKMTConnectModel.h"

#import "MKMTDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKMTUpdateModel.h"
#import "MKMTSelftestController.h"
#import "MKMTSelftestNewController.h"
#import "MKLoRaDebuggerController.h"
#import "MKMTDebuggerModel.h"
#import "MKMTBatteryConsumptionController.h"

@interface MKMTDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKMTDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMTDeviceInfoModel alloc] init];
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKMTUpdateModel *updateModel = [[MKMTUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 5 && indexPath.row == 0) {
        //Battery Consumption Information
        MKMTBatteryConsumptionController *vc = [[MKMTBatteryConsumptionController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKMTDebuggerModel *debuggerModel = [[MKMTDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    if ([MKMTConnectModel shared].isV109) {
        MKMTSelftestNewController *vc = [[MKMTSelftestNewController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    MKMTSelftestController *vc = [[MKMTSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
