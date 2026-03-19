//
//  JCTagListView.m
//  JCTagListView
//
//  Created by 李京城 on 15/7/3.
//  Copyright (c) 2015年 李京城. All rights reserved.
//

#import "JCTagListView.h"
#import "JCTagCell.h"
#import "JCCollectionViewTagFlowLayout.h"
#import "Grintafy-Swift.h"


@interface JCTagListView ()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (nonatomic, copy) JCTagListViewBlock selectedBlock;

@end

@implementation JCTagListView

static NSString * const reuseIdentifier = @"tagListViewItemId";

- (id)initWithFrame:(CGRect)frame
{
    if (self = [super initWithFrame:frame]) {
        [self setup];
    }
    
    return self;
}

- (id)initWithCoder:(NSCoder *)aDecoder
{
    if (self = [super initWithCoder:aDecoder]) {
        [self setup];
    }
    
    return self;
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    
    self.collectionView.frame = self.bounds;
    self.canSelectTags = YES;
}

- (void)setup
{
    _selectedTags = [NSMutableArray array];
    _tags = [NSMutableArray array];
    
    _tagStrokeColor = [UIColor colorWithRed:78.0/255.0f green:102.0/255.0f blue:51.0/255.0f alpha:1];
    _tagBackgroundColor = [UIColor clearColor];
    _tagTextColor = [UIColor colorWithRed:78.0/255.0f green:102.0/255.0f blue:51.0/255.0f alpha:1];
    _tagSelectedTextColor = [UIColor whiteColor];
    _tagSelectedBackgroundColor = [UIColor colorWithRed:0.0/255.0f green:0.0/255.0f blue:0.0/255.0f alpha:1];
    _tagTextFont = [UIFont systemFontOfSize:12.0];
    
    _tagCornerRadius = 4.0f;
    
    JCCollectionViewTagFlowLayout *layout = [[JCCollectionViewTagFlowLayout alloc] init];
    layout.isRTL = self.isRTL;
    
    _collectionView = [[UICollectionView alloc] initWithFrame:self.bounds collectionViewLayout:layout];
    _collectionView.delegate = self;
    _collectionView.dataSource = self;
    _collectionView.scrollEnabled = NO;
    _collectionView.showsHorizontalScrollIndicator = NO;
    _collectionView.showsVerticalScrollIndicator = NO;
    _collectionView.backgroundColor = [UIColor clearColor];
    [_collectionView registerClass:[JCTagCell class] forCellWithReuseIdentifier:reuseIdentifier];
    [self addSubview:_collectionView];
}

- (void)setCompletionBlockWithSelected:(JCTagListViewBlock)completionBlock
{
    self.selectedBlock = completionBlock;
}

#pragma mark - UICollectionViewDelegate | UICollectionViewDataSource

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return self.tags.count;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    JCCollectionViewTagFlowLayout *layout = (JCCollectionViewTagFlowLayout *)collectionView.collectionViewLayout;
    CGSize maxSize = CGSizeMake(collectionView.frame.size.width - layout.sectionInset.left - layout.sectionInset.right, 30.0f);
    
    LanguageHandlerString * model = self.tags[indexPath.item];
    
    CGRect frame = self.isRTL ? [model.ar boundingRectWithSize:maxSize options:NSStringDrawingUsesFontLeading|NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName: self.tagTextFont} context:nil] : [model.en boundingRectWithSize:maxSize options:NSStringDrawingUsesFontLeading|NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName: self.tagTextFont} context:nil];
    
    return CGSizeMake(frame.size.width + 16.0f, 32.0f);
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    JCTagCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseIdentifier forIndexPath:indexPath];
    cell.backgroundColor = self.tagBackgroundColor;
    cell.layer.borderColor = self.tagStrokeColor.CGColor;
    cell.layer.cornerRadius = self.tagCornerRadius;
    
    LanguageHandlerString * model = self.tags[indexPath.item];
    
    cell.titleLabel.text = self.isRTL ? model.ar : model.en;
    cell.titleLabel.textColor = self.tagTextColor;
    cell.titleLabel.font = self.tagTextFont;
    
    for (LanguageHandlerString * mdl in self.selectedTags ){
    
        if ([mdl._id isEqualToString: model._id]) {
        
            cell.backgroundColor = self.tagSelectedBackgroundColor;
            cell.titleLabel.textColor = self.tagSelectedTextColor;
            break;

        }
    }
    
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    if (self.canSelectTags) {
        
        JCTagCell *cell = (JCTagCell *)[collectionView cellForItemAtIndexPath:indexPath];
        
        NSLog(@"words :: %@", self.tags[indexPath.item]);
  
        
        
        if ([self.selectedTags containsObject:self.tags[indexPath.item]]) {
            
            cell.backgroundColor = self.tagBackgroundColor;
            cell.titleLabel.textColor = self.tagTextColor;
            
            [self.selectedTags removeObject:self.tags[indexPath.item]];
            
        } else {
            
            cell.backgroundColor = self.tagSelectedBackgroundColor;
            cell.titleLabel.textColor = self.tagSelectedTextColor;
            [self.selectedTags addObject:self.tags[indexPath.item]];
            
        }
    }
    
    if (self.selectedBlock) {
        
        self.selectedBlock(indexPath.item);
        
    }
    
    [self.delegate getSelectedArr:self.selectedTags];
}

@end
