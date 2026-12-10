#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

// WeChat iPad Login Tweak
// Target: iOS 16.2 / Dopamine / arm64

%hook WXLoginViewController

- (void)viewDidLoad {
    %orig;

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        [(UIView *)[self valueForKey:@"view"] setBackgroundColor:[UIColor whiteColor]];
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
        UITableView *tv = (UITableView *)[self valueForKey:@"tableView"];
        if ([tv isKindOfClass:[UITableView class]]) {
            tv.rowHeight = 60.0;
        }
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
