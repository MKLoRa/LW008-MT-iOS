//
//  MKMTSelftestVoltageThresholdCell.h
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2026/3/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKMTSelftestVoltageThresholdCellModel : NSObject

/// 当前cell所在的index
@property (nonatomic, assign)NSInteger index;

/// 左侧显示的msg
@property (nonatomic, copy)NSString *msg;

/// 0~20
@property (nonatomic, assign)NSInteger threshold;

@end

@protocol MKMTSelftestVoltageThresholdCellDelegate <NSObject>

- (void)mt_selftestVoltageThresholdCell_thresholdChanged:(NSInteger)index threshold:(NSInteger)threshold;

@end

@interface MKMTSelftestVoltageThresholdCell : MKBaseCell

@property (nonatomic, strong)MKMTSelftestVoltageThresholdCellModel *dataModel;

@property (nonatomic, weak)id <MKMTSelftestVoltageThresholdCellDelegate>delegate;

+ (MKMTSelftestVoltageThresholdCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
