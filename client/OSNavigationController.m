#import "OSNavigationController.h"
#import "OSPlatform.h"

@implementation OSNavigationController

- (void)viewDidLoad {
    [super viewDidLoad];
    if ([self.navigationBar respondsToSelector:@selector(setTranslucent:)]) {
        self.navigationBar.translucent = NO;
    }
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)orientation {
    if (OSIsPad()) return YES;
    return orientation == UIInterfaceOrientationPortrait;
}

@end
