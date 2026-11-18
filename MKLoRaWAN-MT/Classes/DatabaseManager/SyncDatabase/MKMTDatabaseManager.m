//
//  MKMTDatabaseManager.m
//

#import "MKMTDatabaseManager.h"

@implementation MKMTDatabaseManager

+ (NSString *)databaseName {
    return @"LoRaWANMTDB";
}

+ (NSString *)tableName {
    return @"LoRaWANMTTable";
}

@end
