#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <sys/sysctl.h>
#import <sys/utsname.h>
#import <string.h>

static BOOL _isEnabled = YES;
static char _fakeMachine[64] = "iPad16,3";
static char _fakeInternalModel[64] = "J720AP";

// Supported iPad models
static const char *kMachineModels[] = {
    "iPad16,3",  // iPad Pro 13" M4
    "iPad14,3",  // iPad Pro 11" M2
    "iPad13,4",  // iPad Pro 11" M1
    "iPad13,18", // iPad 10th Gen
    "iPad14,6",  // iPad mini 6
};
static const char *kInternalModels[] = {
    "J720AP",  // iPad Pro 13" M4
    "J617AP",  // iPad Pro 11" M2 / M1
    "J272AP",  // iPad 10th Gen
    "J311AP",  // iPad mini 6
};
static const int kModelCount = sizeof(kMachineModels) / sizeof(kMachineModels[0]);

static void readPreferences(void) {
    CFPreferencesAppSynchronize(CFSTR("com.user.wechatipadlogin"));
    Boolean keyExists = FALSE;

    // Read enabled
    BOOL prefValue = CFPreferencesGetAppBooleanValue(
        CFSTR("enabled"), CFSTR("com.user.wechatipadlogin"), &keyExists
    );
    if (keyExists) _isEnabled = prefValue;

    // Read selected machine index (0-4)
    CFIndex idx = CFPreferencesGetAppIntegerValue(
        CFSTR("machineIndex"), CFSTR("com.user.wechatipadlogin"), &keyExists
    );
    if (keyExists && idx >= 0 && idx < kModelCount) {
        strlcpy(_fakeMachine, kMachineModels[idx], sizeof(_fakeMachine));
        strlcpy(_fakeInternalModel, kInternalModels[idx], sizeof(_fakeInternalModel));
    }
}

%hookf(int, sysctlbyname, const char *name, void *oldp, size_t *oldlenp, void *newp, size_t newlen)
{
    int ret = %orig;
    if (!_isEnabled || ret != 0 || oldp == NULL || oldlenp == NULL || *oldlenp == 0) {
        return ret;
    }
    if (strcmp(name, "hw.machine") == 0) {
        strlcpy((char *)oldp, _fakeMachine, *oldlenp);
    } else if (strcmp(name, "hw.model") == 0) {
        strlcpy((char *)oldp, _fakeInternalModel, *oldlenp);
    }
    return ret;
}

%hookf(int, sysctl, int *name, u_int namelen, void *oldp, size_t *oldlenp, void *newp, size_t newlen)
{
    int ret = %orig;
    if (!_isEnabled || ret != 0 || oldp == NULL || oldlenp == NULL || *oldlenp == 0) {
        return ret;
    }
    if (namelen == 2 && name[0] == CTL_HW && name[1] == HW_MACHINE) {
        strlcpy((char *)oldp, _fakeMachine, *oldlenp);
    } else if (namelen == 2 && name[0] == CTL_HW && name[1] == HW_MODEL) {
        strlcpy((char *)oldp, _fakeInternalModel, *oldlenp);
    }
    return ret;
}

%hookf(int, uname, struct utsname *name)
{
    int ret = %orig;
    if (!_isEnabled || ret != 0 || name == NULL) {
        return ret;
    }
    strlcpy(name->machine, _fakeMachine, sizeof(name->machine));
    strlcpy(name->nodename, "iPad", sizeof(name->nodename));
    return ret;
}

%hook UIDevice
- (NSString *)model
{
    if (!_isEnabled) return %orig;
    return @"iPad";
}
%end

%ctor
{
    readPreferences();
    %init;
    NSLog(@"[WeChatIPadLogin] Loaded (enabled=%d, machine=%s, model=%s)", _isEnabled, _fakeMachine, _fakeInternalModel);
}
