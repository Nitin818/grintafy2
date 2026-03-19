
#import <UIKit/UIKit.h>


@interface JCCollectionViewTagFlowLayout : UICollectionViewFlowLayout

- (NSArray*)calculateContentHeight:(NSArray *)tags;
@property BOOL isRTL;
@property (nonatomic, assign) CGFloat contentHeight;
@end
