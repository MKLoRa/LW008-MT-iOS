#import "MKMTUpdateModel.h"

#import "MKMTCentralManager.h"

@implementation MKMTUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKMTCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_mt_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKMTCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKMTCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_mt_centralDeallocNotification" object:nil];
}

@end
