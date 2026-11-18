//
//  MKMTDebuggerModel.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKMTDebuggerModel.h"

#import "MKMTCentralManager.h"
#import "MKLoRaLogDatabaseManager.h"

@interface MKMTDebuggerModel ()<mk_mt_centralManagerLogDelegate>

@property (nonatomic, copy)void (^logBlock)(NSString *log);

@end

@implementation MKMTDebuggerModel

#pragma mark - MKLoRaDebuggerPageProtocol
- (void)fetchLogDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                     failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager readLocalLogsWithMacAddress:self.macAddress
                                               databaseName:@"MKMTLogDB"
                                               tableName:@"MKMTLogDataTable"
                                               sucBlock:sucBlock
                                            failedBlock:failedBlock];
}

- (void)deleteAllLogsWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager deleteDatasWithMacAddress:self.macAddress
                                             databaseName:@"MKMTLogDB"
                                             tableName:@"MKMTLogDataTable"
                                             sucBlock:sucBlock
                                          failedBlock:failedBlock];
}

- (void)insertLogDatas:(NSArray<NSDictionary *> *)logList
            macAddress:(NSString *)macAddress
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager insertLogDatas:logList
                                macAddress:macAddress
                                  databaseName:@"MKMTLogDB"
                                  tableName:@"MKMTLogDataTable"
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
}

- (void)startDebuggerModeWithLogBlock:(void (^)(NSString * _Nonnull))logBlock {
    self.logBlock = logBlock;
    [MKMTCentralManager shared].logDelegate = self;
    [[MKMTCentralManager shared] notifyLogData:YES];
}

- (void)stopDebuggerMode {
    self.logBlock = nil;
    [[MKMTCentralManager shared] notifyLogData:NO];
}

#pragma mark - mk_mt_centralManagerLogDelegate
- (void)mk_mt_receiveLog:(NSString *)deviceLog {
    if (!self.logBlock || deviceLog.length == 0) {
        return;
    }
    self.logBlock(deviceLog);
}

#pragma mark - getter
- (BOOL)isDeviceConnected {
    return ([MKMTCentralManager shared].connectStatus == mk_mt_centralConnectStatusConnected);
}


#pragma mark - MKLoRaDebuggerPageProtocol optional
- (NSString *)debuggerModeStartNotificationName {
    return @"mk_mt_startDebuggerMode";
}

- (NSString *)debuggerModeStopNotificationName {
    return @"mk_mt_stopDebuggerMode";
}

- (NSString *)popToRootViewControllerNotificationName {
    return @"mk_mt_popToRootViewControllerNotification";
}

- (NSString *)peripheralConnectStateChangedNotificationName {
    return mk_mt_peripheralConnectStateChangedNotification;
}

@end
