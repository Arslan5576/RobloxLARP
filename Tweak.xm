#import <UIKit/UIKit.h>

static NSString *const kRealBalance = @"0"; 
static NSString *const kFakeBalance = @"28B+"; 

%hook UILabel

- (void)setText:(NSString *)text {
    if (text != nil) {
        if ([text isEqualToString:kRealBalance]) {
            text = kFakeBalance;
        }
        else if ([text isEqualToString:[NSString stringWithFormat:@"%@ Robux", kRealBalance]]) {
            text = [NSString stringWithFormat:@"%@ Robux", kFakeBalance];
        }
    }
    %orig(text);
}

- (void)setAttributedText:(NSAttributedString *)attributedText {
    if (attributedText != nil && [attributedText.string isEqualToString:kRealBalance]) {
        NSDictionary *attributes = [attributedText attributesAtIndex:0 effectiveRange:NULL];
        attributedText = [[NSAttributedString alloc] initWithString:kFakeBalance attributes:attributes];
    }
    %orig(attributedText);
}

%end
