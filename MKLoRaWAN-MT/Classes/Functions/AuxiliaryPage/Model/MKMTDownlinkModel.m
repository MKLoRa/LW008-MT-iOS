#import "MKMTDownlinkModel.h"

#import "MKMTInterface.h"
#import "MKMTInterface+MKMTConfig.h"

@implementation MKMTDownlinkModel

- (NSArray<NSString *> *)strategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE",@"WIFI+BLE+GPS"];
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKMTInterface mt_readDownlinkPositioningStrategyWithSucBlock:^(id  _Nonnull returnData) {
        self.positioningStrategy = [returnData[@"result"][@"strategy"] integerValue];
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKMTInterface mt_configDownlinkPositioningStrategy:self.positioningStrategy sucBlock:^{
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

@end
