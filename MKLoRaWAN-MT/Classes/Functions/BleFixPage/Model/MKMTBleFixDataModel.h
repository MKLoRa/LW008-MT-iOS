//
//  MKMTBleFixDataModel.h
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2022/3/16.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#import "MKMTFilterBleFixProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKMTBleFixDataModel : NSObject<MKMTFilterBleFixProtocol>

/// 导航栏标题
@property (nonatomic, copy) NSString *pageTitle;

/// 保存按钮图标名（不带 .png）
@property (nonatomic, copy) NSString *saveIconName;

@end

NS_ASSUME_NONNULL_END
