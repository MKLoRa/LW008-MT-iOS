//
//  MKMTNewBatteryInfoCell.h
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKMTNewBatteryInfoCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, copy)NSString *workTimes;

@property (nonatomic, copy)NSString *advCount;

@property (nonatomic, copy)NSString *axisWakeupTimes;

@property (nonatomic, copy)NSString *bleScanTime;

@property (nonatomic, copy)NSString *wifiScanTime;

@property (nonatomic, copy)NSString *gpsL76PositionTime;

@property (nonatomic, copy)NSString *gpsLR1110PositionTime;

@property (nonatomic, copy)NSString *stationaryTotalTime;

@property (nonatomic, copy)NSString *motionPositionTime;

@property (nonatomic, copy)NSString *loraSendCount;

@property (nonatomic, copy)NSString *loraPowerConsumption;

@property (nonatomic, copy)NSString *batteryPower;

@end

@interface MKMTNewBatteryInfoCell : MKBaseCell

@property (nonatomic, strong)MKMTNewBatteryInfoCellModel *dataModel;

+ (MKMTNewBatteryInfoCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
