//
//  MKMTSelftestNewModel.h
//  MKLoRaWAN-MT_Example
//
//  Created by aa on 2026/3/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKMTSelftestNewModel : NSObject

@property (nonatomic, copy)NSString *gps;

@property (nonatomic, copy)NSString *acceData;

@property (nonatomic, copy)NSString *flash;

@property (nonatomic, copy)NSString *pcbaStatus;

//LoRa
/// 0-2.2v  20-3.2v
@property (nonatomic, assign)NSInteger voltageThreshold1;

@property (nonatomic, copy)NSString *sampleInterval1;

@property (nonatomic, copy)NSString *sampleTimes1;

//GPS
/// 0-2.2v  20-3.2v
@property (nonatomic, assign)NSInteger voltageThreshold2;

@property (nonatomic, copy)NSString *sampleInterval2;

@property (nonatomic, copy)NSString *sampleTimes2;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
