//
//  ABCAutoCompleteTextView.m
//  ABCAutoCompleteTextView
//
//  Created by Adam Cooper on 10/16/15.
//  Copyright © 2015 Adam Cooper. All rights reserved.
//

#import "ABCAutoCompleteTextView.h"
#import "Grintafy-Swift.h"


@interface ABCAutoCompleteTextView () <UITableViewDelegate, UITableViewDataSource , UITextViewDelegate>

@property (nonatomic, strong) NSMutableArray *matchingSearchResults;

@end


@implementation ABCAutoCompleteTextView {
    int _currentWordIndex;
}


- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super initWithCoder:coder];
    if (self) {
        [self initialize];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self initialize];
    }
    return self;
}

- (void)initialize {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(textChanged:) name:UITextViewTextDidChangeNotification object:nil];
    
    self.usernamesArrayMutable = [NSMutableArray new];
    self.usernamesRemoved      = [NSMutableArray new];
    
//    self.textAlignment = L102Language.isRTL ? NSTextAlignmentRight : NSTextAlignmentRight;
//    self.delegate = self;
    
    //    self.tableView.hidden = YES;
    
    //    [self setInputAccessoryView:self.tableView];
}

#pragma mark - Methods



- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text {

    if ([text isEqualToString:@""]) {
        [self checkForRemovedUser : [self.text componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]];
    }

    NSString * stringToRange = [textView.text substringWithRange:NSMakeRange(0,range.location)];

               // Appending the currently typed charactor
               stringToRange = [stringToRange stringByAppendingString:text];

               // Processing the last typed word
               NSArray *wordArray       = [stringToRange componentsSeparatedByString:@" "];
               NSString * wordTyped     = [wordArray lastObject];

               // wordTyped will give you the last typed object
               NSLog(@"\nWordTyped :  %@",wordTyped);

    return  true;
}




- (void)textChanged:(NSNotification *)notification {
    
    if (_shouldHide) {
        return;
    }
    
    //    [self setNeedsDisplay];
    NSRange selectedRange = self.selectedRange;
    
    UITextPosition *beginning = self.beginningOfDocument;
    UITextPosition *start = [self positionFromPosition:beginning offset:selectedRange.location];
    UITextPosition *end = [self positionFromPosition:start offset:selectedRange.length];
    
    UITextRange* textRange = [self.tokenizer rangeEnclosingPosition:end withGranularity:UITextGranularityWord inDirection:(UITextLayoutDirectionLeft)];

    NSString *wordTyped = [self textInRange:textRange];
    
    //    NSArray *wordsInSentence = [self.text componentsSeparatedByString:@" "];//(This is Bug, according to me)
    NSArray *wordsInSentence = [self.text componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    
    int indexInSavedArray = 0;
    
    for (NSString *string in wordsInSentence) {
        
        NSRange textRange = [self.text rangeOfString:string];
        
        if (selectedRange.location >= textRange.location && selectedRange.location >= (textRange.location + textRange.length) ) {
            
            NSLog(@"STRING: %@", string);
            
            if ([string hasPrefix:@"@"] ) {
                
                NSLog(@"USER: %@", wordTyped);
                
                [self.delegatenew didChangeMentionText:wordTyped];
                
                [self refreshSearchResultsWithUsername: string];
                
                _currentWordIndex = indexInSavedArray;
                
            } else {
                
                self.matchingSearchResults = [NSMutableArray array];
                
                [self.tableView reloadData];
                
            }
        }
        
        
        
        
        indexInSavedArray++;
    }
}

-(void)hideTableView {
    //    NSArray *wordsInSentence = [self.text componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    //    for (NSString *string in wordsInSentence) {
    //            if ([string hasPrefix:@"@"] ) {
    //                NSString *username = [string substringFromIndex:1];
    //                FollowerFollowingData *dataObj = [FollowerFollowingData getInstance];
    //                dataObj.userName = username;
    //                [self.usernamesRemoved addObject:dataObj];
    //            }
    //    }
    
    self.matchingSearchResults = nil;
    self.tableView.hidden = true;
    [self.tableView reloadData];
}

-(void)refreshSearchResultsWithHashtag: (NSString *)hashtag {
    
    if ([hashtag hasPrefix:@"#"]) {
        hashtag = [hashtag substringFromIndex:1];
    }
    
    NSArray *array = nil;
    
    NSMutableArray *formattedResults = [NSMutableArray array];
    
    if (hashtag.length > 0) {
        
        array = [self.hashtagsArray filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"self BEGINSWITH[c] %@", hashtag]];
    }
    
    for (NSString *hashtag in array) {
        
        NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
        [dictionary setObject:hashtag forKey:@"text"];
        [dictionary setObject:@"hashtag" forKey:@"type"];
        [formattedResults addObject:dictionary];
    }
    
    
    self.matchingSearchResults = formattedResults;
    [self.tableView reloadData];
    
}

-(void)refreshSearchResultsWithUsername: (NSString *)username {
    
    if ([username hasPrefix:@"@"]) {
        username = [username substringFromIndex:1];
    }
    
    NSArray *array = nil;
    
    NSMutableArray *formattedResults = [NSMutableArray array];
    
    
    if (self.usernamesArrayMutable.count == 0) {
        self.usernamesArrayMutable = self.usernamesArray.mutableCopy;
    }
    
    array = self.usernamesArray;
    
//    if (username.length > 0) {
//
//        array = [self.usernamesArrayMutable filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
//
//            FollowerFollowingData * obj = (FollowerFollowingData *) evaluatedObject;
//
//            return [[obj.userName lowercaseString] hasPrefix:username];
//        }]];
//    }
//
    for (FollowerFollowingData * model in array) {

        NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];

        [dictionary setObject:model.userName forKey:@"text"];
        [dictionary setObject:@"username" forKey:@"type"];
        [dictionary setObject:model forKey:@"model"];

        [formattedResults addObject:dictionary];
    }
    
    self.matchingSearchResults = formattedResults;
    
    if (self.matchingSearchResults == nil || _matchingSearchResults == nil  || [_matchingSearchResults count] == 0 ) {
        
        self.tableView.hidden = true;
        
    } else {
        
        self.tableView.hidden = false;
    }
    
    [self.tableView reloadData];
}


#pragma mark - checkForRemovedUser

- (void) checkForRemovedUser :(NSArray *) arr {
    
    NSMutableArray * temp = [NSMutableArray new];
    
    
    for (FollowerFollowingData * model  in self.usernamesRemoved) {
        
        if ([arr containsObject: [NSString stringWithFormat:@"@%@",model.userName]]) {
            
        }else {
            
            [self.usernamesArrayMutable addObject:model];
            [temp addObject:model];
            //            [self.usernamesRemoved removeObject:model];
        }
    }
    
    for (FollowerFollowingData * model  in temp) {
        
        [self.usernamesRemoved removeObject:model];
    }
    
}



#pragma mark - UITableView Delegate Methods

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    NSDictionary *chosenDictionary = [self.matchingSearchResults objectAtIndex:indexPath.row];
    
    NSString *chosenWord = [chosenDictionary objectForKey:@"text"];
    
    //    [NSCharacterSet whitespaceAndNewlineCharacterSet]
    NSMutableArray *array = [NSMutableArray arrayWithArray:[self.text componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]];
    
    //    NSMutableArray *array = [NSMutableArray arrayWithArray:[self.text componentsSeparatedByString:@" "]];
    
    NSString *indexWord = [array objectAtIndex:_currentWordIndex];
    
    if ([indexWord hasPrefix:@"@"]) {
        
        [array replaceObjectAtIndex:_currentWordIndex withObject:[NSString stringWithFormat:@"@%@ ",chosenWord]];
        
    } else if ([indexWord hasPrefix:@"#"]) {
        
        [array replaceObjectAtIndex:_currentWordIndex withObject:[NSString stringWithFormat:@"#%@ ",chosenWord]];
    }
    
    [self.usernamesRemoved addObject:[chosenDictionary objectForKey:@"model"]];
    //    [self.usernamesArrayMutable removeObject:[chosenDictionary objectForKey:@"model"]];
    
    NSString * totalString = [array componentsJoinedByString:@" "];
    
    
    [self setText:totalString];
    self.shouldHide = YES;
    self.matchingSearchResults = nil;
    self.tableView.hidden = true;
    [self.tableView reloadData];
    
    [[NSNotificationCenter defaultCenter] postNotificationName:@"TEXT_VIEW_UPDATE" object:nil];
    
}


#pragma mark - UITableView Datasource Methods

-(void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    if ([cell respondsToSelector:@selector(setSeparatorInset:)]) {
        [cell setSeparatorInset:UIEdgeInsetsZero];
    }
    
    if ([cell respondsToSelector:@selector(setLayoutMargins:)]) {
        [cell setLayoutMargins:UIEdgeInsetsZero];
    }
}

-(void)viewDidLayoutSubviews
{
    if ([self.tableView respondsToSelector:@selector(setSeparatorInset:)]) {
        [self.tableView setSeparatorInset:UIEdgeInsetsZero];
    }
    
    if ([self.tableView respondsToSelector:@selector(setLayoutMargins:)]) {
        [self.tableView setLayoutMargins:UIEdgeInsetsZero];
    }
}

-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    
    if (self.matchingSearchResults == nil || _matchingSearchResults == nil  || [_matchingSearchResults count] == 0 ) {
        
        self.tableView.hidden = true;
        
    } else {
        
        self.tableView.hidden = false;
    }
    
    return self.matchingSearchResults.count;
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    NSDictionary *chosenDictionary = [self.matchingSearchResults objectAtIndex:indexPath.row];
    
    NSString *word = [chosenDictionary objectForKey:@"text"];
    NSString *type = [chosenDictionary objectForKey:@"type"];
    
    TagFriendsTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TagFriendsTableViewCell"];
    
    if (!cell) {
        cell = [[TagFriendsTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"TagFriendsTableViewCell"];
    }
    
    if ([type isEqualToString:@"hashtag"]) {
        word = [NSString stringWithFormat:@"#%@",word];
    } else {
        word = [NSString stringWithFormat:@"@%@",word];
    }
    
    [cell configureWithModel: [chosenDictionary objectForKey:@"model"]];
    
    //    [cell. setText:word];
//    [cell setBackgroundColor:[UIColor blackColor]];
    
    return cell;
}


#pragma mark - Properties

-(NSMutableArray *)matchingSearchResults {
    if (!_matchingSearchResults) {
        _matchingSearchResults = [NSMutableArray array];
    }
    return _matchingSearchResults;
}

-(UITableView *)tableView {
    
    if (!_tableView) {
        
        _tableView= [[UITableView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width, 88) style:UITableViewStylePlain];
        [_tableView setDelegate:self];
        [_tableView setDataSource:self];
        //        [_tableView setTransform:CGAffineTransformMakeRotation(-M_PI)];
        [_tableView setTableFooterView:[[UIView alloc] initWithFrame:CGRectZero]];
        [_tableView setBackgroundColor:[UIColor whiteColor]];
        
        _tableView.rowHeight = 64;
        _tableView.estimatedRowHeight  = 56;
        
        
        _tableView.hidden = YES;
        UINib *cellNib = [UINib nibWithNibName:@"TagFriendsTableViewCell" bundle:nil];
        [self.tableView registerNib:cellNib forCellReuseIdentifier:@"TagFriendsTableViewCell"];
    }
    return _tableView;
}

@end
