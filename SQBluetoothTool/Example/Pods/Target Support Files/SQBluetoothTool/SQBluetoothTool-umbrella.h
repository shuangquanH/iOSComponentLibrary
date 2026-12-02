#ifdef __OBJC__
#import <UIKit/UIKit.h>
#else
#ifndef FOUNDATION_EXPORT
#if defined(__cplusplus)
#define FOUNDATION_EXPORT extern "C"
#else
#define FOUNDATION_EXPORT extern
#endif
#endif
#endif

#import "SQBluetoothCmd.h"
#import "SQBluetoothDeviceModel.h"
#import "SQBluetoothTool.h"

FOUNDATION_EXPORT double SQBluetoothToolVersionNumber;
FOUNDATION_EXPORT const unsigned char SQBluetoothToolVersionString[];

