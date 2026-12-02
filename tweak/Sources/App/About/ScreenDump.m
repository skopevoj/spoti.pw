#import "Core/SGCore.h"
#import "Settings/SGPageStyle.h"
#import "Diagnostics/Diagnostics.h"
#import "About.h"

// A dump of what is on screen, for sending to whoever is looking into a layout problem. Mod Settings is
// in the way of the screen that matters, so the row asks first, waits, and only then takes the tree:
// the time is for closing settings and opening the screen (Home, say). The tree is the same text the
// FLEX builds serve (Diagnostics.x): every window's views with their frames, colours and identifiers,
// the view controllers, and the mod's switches. It also holds whatever text is on screen at the time,
// such as playlist and track names, so the sheet says so before it goes anywhere.
static const NSTimeInterval kDelay = 8;

static void shareDump(void) {
    NSString *tree = SGScreenTree();
    NSMutableString *text = [NSMutableString stringWithFormat:@"mod %@, Spotify %@\n\n", @(SG_VERSION),
        [NSBundle.mainBundle objectForInfoDictionaryKey:@"CFBundleShortVersionString"] ?: @"unknown"];
    [text appendString:tree];
    NSURL *url = [NSURL fileURLWithPath:[NSTemporaryDirectory() stringByAppendingPathComponent:@"spotifyglass-screen-dump.txt"]];
    [text writeToURL:url atomically:YES encoding:NSUTF8StringEncoding error:nil];
    SGLog(@"screen dump: %lu characters", (unsigned long)text.length);

    UIViewController *top = SGTopController();
    UIActivityViewController *sheet = [[UIActivityViewController alloc] initWithActivityItems:@[url] applicationActivities:nil];
    sheet.popoverPresentationController.sourceView = top.view;
    [top presentViewController:sheet animated:YES completion:nil];
}

void SGSendScreenDump(void) {
    NSString *message = [NSString stringWithFormat:@"Close Mod Settings and go to the screen you want dumped. In %d seconds the share sheet opens with a text file to send. It lists what is on screen, including any playlist or track names, so look it over first.", (int)kDelay];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Screen dump" message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"Start" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kDelay * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ shareDump(); });
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [SGTopController() presentViewController:alert animated:YES completion:nil];
}
