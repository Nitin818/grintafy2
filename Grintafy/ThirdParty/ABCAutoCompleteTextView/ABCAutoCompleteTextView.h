//
//  ABCAutoCompleteTextView.h
//  ABCAutoCompleteTextView
//
//  Created by Adam Cooper on 10/16/15.
//  Copyright © 2015 Adam Cooper. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol ABCAutoCompleteTextViewDelegate <NSObject>

- (void) didChangeMentionText:(NSString*)mention;

@end

@interface ABCAutoCompleteTextView : UITextView

@property (nonatomic, weak) id <ABCAutoCompleteTextViewDelegate> delegatenew; //define MyClassDelegate as delegate

//Data Arrays
@property (nonatomic, strong) NSArray *usernamesArray;
@property (nonatomic, strong) NSArray *hashtagsArray;
@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) NSMutableArray * usernamesRemoved;
@property (nonatomic , strong) NSMutableArray * usernamesArrayMutable;
@property (assign) BOOL shouldHide;
- (void) checkForRemovedUser :(NSArray *) arr ;
-(void) refreshSearchResultsWithUsername: (NSString *)username;
-(void)hideTableView;
@end
