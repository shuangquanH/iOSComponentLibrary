//
//  SQDeviceRingServer.m
//  SQDeviceSound
//
//  Created by 爵耳 on 2021/9/1.
//

#import "SQDeviceRingServer.h"
#import <AudioToolbox/AudioToolbox.h>

static NSString *soundPath = @"/System/Library/Audio/UISounds/";
static NSArray  *soundNamesArr;

@implementation SQDeviceRingServer

/** 获取所有铃声名称 */
+ (NSArray *)getAllSoundNames {
    if (!soundNamesArr) {
        NSFileManager *manager = [NSFileManager defaultManager];
        soundNamesArr = [manager contentsOfDirectoryAtPath:soundPath error:nil];
    }
    return soundNamesArr;
}

/** 响铃 */
+ (void)soundWithName:(NSString *)name {
    SystemSoundID soundID;
    NSString *soundname = [NSString stringWithFormat:@"%@%@", soundPath, name];
    NSURL* sample = [[NSURL alloc]initWithString:soundname];
    OSStatus err = AudioServicesCreateSystemSoundID((__bridge CFURLRef _Nonnull)(sample), &soundID);
    if (err) {
        NSLog(@"Error occurred assigning system sound!");
        return;
    }
    AudioServicesPlaySystemSound(soundID);
}

/** 震动 */
+ (void)vibration {
    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);
}
@end
