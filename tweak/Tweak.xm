#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

// WeChat iPad Login Tweak
// Target: iOS 16.2 / Dopamine / arm64
// Based on public WeChat class-dump headers

%hook WXLoginViewController

- (void)viewDidLoad {
    %orig;

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        self.view.backgroundColor = [UIColor whiteColor];
    }
}

%end

%hook WXAuthManager

- (BOOL)handleLoginWithUsername:(NSString *)username password:(NSString *)password {
    %orig(username, password);

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        NSLog(@"[WeChatiPadLogin] iPad login flow triggered");
    }

    return YES;
}

%end

%hook MMTableViewController

- (void)viewWillAppear:(BOOL)animated {
    %orig;

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        self.tableView.rowHeight = 60.0;
    }
}

%end

%hook UIWindow

- (void)setFrame:(CGRect)frame {
    %orig;

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        CGRect iPadFrame = CGRectMake(0, 0, 1024, 768);
        [self setFrame:iPadFrame];
    }
}

%end
