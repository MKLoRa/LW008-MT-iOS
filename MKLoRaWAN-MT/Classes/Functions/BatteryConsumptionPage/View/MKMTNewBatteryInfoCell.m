//
//  MKMTNewBatteryInfoCell.m
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKMTNewBatteryInfoCell.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "UIView+MKAdd.h"

#import "MKCustomUIAdopter.h"

@implementation MKMTNewBatteryInfoCellModel
@end

@interface MKMTNewBatteryInfoCell ()

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)UILabel *workTimeLabel;

@property (nonatomic, strong)UILabel *advCountLabel;

@property (nonatomic, strong)UILabel *axisWakeupTimesLabel;

@property (nonatomic, strong)UILabel *bleScanTimeLabel;

@property (nonatomic, strong)UILabel *wifiScanTimeLabel;

@property (nonatomic, strong)UILabel *gpsL76PositionTimeLabel;

@property (nonatomic, strong)UILabel *gpsLR1110PositionTimeLabel;

@property (nonatomic, strong)UILabel *stationaryTotalTimeLabel;

@property (nonatomic, strong)UILabel *motionPositionTimeLabel;

@property (nonatomic, strong)UILabel *loraSendCountLabel;

@property (nonatomic, strong)UILabel *loraPowerLabel;

@property (nonatomic, strong)UILabel *batteryPowerLabel;

@end

@implementation MKMTNewBatteryInfoCell

+ (MKMTNewBatteryInfoCell *)initCellWithTableView:(UITableView *)tableView {
    MKMTNewBatteryInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MKMTNewBatteryInfoCellIdenty"];
    if (!cell) {
        cell = [[MKMTNewBatteryInfoCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"MKMTNewBatteryInfoCellIdenty"];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self.contentView addSubview:self.msgLabel];
        [self.contentView addSubview:self.workTimeLabel];
        [self.contentView addSubview:self.advCountLabel];
        [self.contentView addSubview:self.bleScanTimeLabel];
        [self.contentView addSubview:self.wifiScanTimeLabel];
        [self.contentView addSubview:self.axisWakeupTimesLabel];
        [self.contentView addSubview:self.gpsL76PositionTimeLabel];
        [self.contentView addSubview:self.gpsLR1110PositionTimeLabel];
        [self.contentView addSubview:self.stationaryTotalTimeLabel];
        [self.contentView addSubview:self.motionPositionTimeLabel];
        [self.contentView addSubview:self.loraPowerLabel];
        [self.contentView addSubview:self.loraSendCountLabel];
        [self.contentView addSubview:self.batteryPowerLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.msgLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(10.f);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    [self.workTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.msgLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.advCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.workTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.axisWakeupTimesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.advCountLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.bleScanTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.axisWakeupTimesLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.wifiScanTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.bleScanTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.gpsL76PositionTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.wifiScanTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.gpsLR1110PositionTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.gpsL76PositionTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.stationaryTotalTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.gpsLR1110PositionTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.motionPositionTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.stationaryTotalTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.loraSendCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.motionPositionTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.loraPowerLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.loraSendCountLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.batteryPowerLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.loraPowerLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
}

#pragma mark - setter
- (void)setDataModel:(MKMTNewBatteryInfoCellModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel || ![_dataModel isKindOfClass:MKMTNewBatteryInfoCellModel.class]) {
        return;
    }
    self.msgLabel.text = SafeStr(_dataModel.msg);
    self.workTimeLabel.text = [SafeStr(_dataModel.workTimes) stringByAppendingString:@" s"];
    self.advCountLabel.text = [SafeStr(_dataModel.advCount) stringByAppendingString:@" times"];
    self.axisWakeupTimesLabel.text = [SafeStr(_dataModel.axisWakeupTimes) stringByAppendingString:@"s"];
    self.bleScanTimeLabel.text = [SafeStr(_dataModel.bleScanTime) stringByAppendingString:@"s"];
    self.wifiScanTimeLabel.text = [SafeStr(_dataModel.wifiScanTime) stringByAppendingString:@"s"];
    self.gpsL76PositionTimeLabel.text = [SafeStr(_dataModel.gpsL76PositionTime) stringByAppendingString:@"s"];
    self.gpsLR1110PositionTimeLabel.text = [SafeStr(_dataModel.gpsLR1110PositionTime) stringByAppendingString:@"s"];
    self.stationaryTotalTimeLabel.text = [SafeStr(_dataModel.stationaryTotalTime) stringByAppendingString:@"s"];
    self.motionPositionTimeLabel.text = [SafeStr(_dataModel.motionPositionTime) stringByAppendingString:@"s"];
    self.loraPowerLabel.text = [SafeStr(_dataModel.loraPowerConsumption) stringByAppendingString:@" mAS"];
    self.loraSendCountLabel.text = [SafeStr(_dataModel.loraSendCount) stringByAppendingString:@" times"];
    self.batteryPowerLabel.text = [NSString stringWithFormat:@"%.3f %@",([_dataModel.batteryPower integerValue] * 0.001),@"mAH"];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.font = MKFont(15.f);
    }
    return _msgLabel;
}

- (UILabel *)workTimeLabel {
    if (!_workTimeLabel) {
        _workTimeLabel = [self fetchValueLabel];
    }
    return _workTimeLabel;
}

- (UILabel *)advCountLabel {
    if (!_advCountLabel) {
        _advCountLabel = [self fetchValueLabel];
    }
    return _advCountLabel;
}

- (UILabel *)bleScanTimeLabel {
    if (!_bleScanTimeLabel) {
        _bleScanTimeLabel = [self fetchValueLabel];
    }
    return _bleScanTimeLabel;
}

- (UILabel *)wifiScanTimeLabel {
    if (!_wifiScanTimeLabel) {
        _wifiScanTimeLabel = [self fetchValueLabel];
    }
    return _wifiScanTimeLabel;
}

- (UILabel *)axisWakeupTimesLabel {
    if (!_axisWakeupTimesLabel) {
        _axisWakeupTimesLabel = [self fetchValueLabel];
    }
    return _axisWakeupTimesLabel;
}

- (UILabel *)gpsL76PositionTimeLabel {
    if (!_gpsL76PositionTimeLabel) {
        _gpsL76PositionTimeLabel = [self fetchValueLabel];
    }
    return _gpsL76PositionTimeLabel;
}

- (UILabel *)gpsLR1110PositionTimeLabel {
    if (!_gpsLR1110PositionTimeLabel) {
        _gpsLR1110PositionTimeLabel = [self fetchValueLabel];
    }
    return _gpsLR1110PositionTimeLabel;
}

- (UILabel *)stationaryTotalTimeLabel {
    if (!_stationaryTotalTimeLabel) {
        _stationaryTotalTimeLabel = [self fetchValueLabel];
    }
    return _stationaryTotalTimeLabel;
}

- (UILabel *)motionPositionTimeLabel {
    if (!_motionPositionTimeLabel) {
        _motionPositionTimeLabel = [self fetchValueLabel];
    }
    return _motionPositionTimeLabel;
}

- (UILabel *)loraSendCountLabel {
    if (!_loraSendCountLabel) {
        _loraSendCountLabel = [self fetchValueLabel];
    }
    return _loraSendCountLabel;
}

- (UILabel *)loraPowerLabel {
    if (!_loraPowerLabel) {
        _loraPowerLabel = [self fetchValueLabel];
    }
    return _loraPowerLabel;
}

- (UILabel *)batteryPowerLabel {
    if (!_batteryPowerLabel) {
        _batteryPowerLabel = [self fetchValueLabel];
    }
    return _batteryPowerLabel;
}

- (UILabel *)fetchValueLabel {
    UILabel *label = [[UILabel alloc] init];
    label.textColor = DEFAULT_TEXT_COLOR;
    label.textAlignment = NSTextAlignmentLeft;
    label.font = MKFont(13.f);
    return label;
}

@end
