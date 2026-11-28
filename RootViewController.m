#import "RootViewController.h"

@implementation RootViewController {
	UIWebView *_web;
}

- (void)dealloc {
	[_web release];
	[super dealloc];
}

- (void)viewDidLoad {
	[super viewDidLoad];
	self.view.backgroundColor = [UIColor blackColor];

	_web = [[UIWebView alloc] initWithFrame:self.view.bounds];
	_web.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
	_web.opaque = NO;
	_web.backgroundColor = [UIColor blackColor];
	_web.scalesPageToFit = NO;
	if ([_web respondsToSelector:@selector(scrollView)]) {
		UIScrollView *sv = [_web performSelector:@selector(scrollView)];
		sv.bounces = NO;
		sv.scrollEnabled = NO;
	}
	[self.view addSubview:_web];

	// Page is bundled inside the .app; no network, no Safari.
	NSString *path = [[NSBundle mainBundle] pathForResource:@"index" ofType:@"html"];
	[_web loadRequest:[NSURLRequest requestWithURL:[NSURL fileURLWithPath:path]]];
}

- (BOOL)prefersStatusBarHidden { return YES; }
- (BOOL)shouldAutorotate { return YES; }
- (NSUInteger)supportedInterfaceOrientations { return UIInterfaceOrientationMaskAll; }
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)o { return YES; }
@end
