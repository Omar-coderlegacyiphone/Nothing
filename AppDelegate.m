#import "AppDelegate.h"
#import "RootViewController.h"

@implementation AppDelegate
@synthesize window = _window;

- (void)dealloc {
	[_window release];
	[super dealloc];
}

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
	[application setStatusBarHidden:YES];
	UIWindow *w = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
	w.backgroundColor = [UIColor blackColor];
	RootViewController *vc = [[RootViewController alloc] init];
	w.rootViewController = vc;
	[vc release];
	self.window = w;
	[w release];
	[self.window makeKeyAndVisible];
	return YES;
}
@end
