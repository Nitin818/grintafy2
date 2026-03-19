//
//  UPStackMenuItem.m
//  UPStackButtonDemo
//
//  Created by Paul Ulric on 21/01/2015.
//  Copyright (c) 2015 Paul Ulric. All rights reserved.
//

#import "UPStackMenuItem.h"


const static CGFloat kStackItemInternMargin = 8;

const static UPStackMenuItemLabelPosition_e kStackMenuItemDefaultLabelPosition  = UPStackMenuItemLabelPosition_left;


@interface UPStackMenuItem() {
    UIButton *_imageButton;
    UILabel *_label;
    UIView *_labelContainer;
    UIButton *_button;
    
    BOOL _isExpanded;
    BOOL _isAnimating;
}
@end


@implementation UPStackMenuItem

- (id)initWithImage:(UIImage*)image
{
    return [self initWithImage:image highlightedImage:nil title:nil];
}

- (id)initWithImage:(UIImage*)image highlightedImage:(UIImage*)highlightedImage title:(NSString*)title
{
    return [self initWithImage:image highlightedImage:highlightedImage title:title font:nil];
}

- (id)initWithImage:(UIImage*)image highlightedImage:(UIImage*)highlightedImage title:(NSString*)title font:(UIFont*)font
{
    self = [super initWithFrame:CGRectZero];
    if(self) {
        _image = image;
        _highlightedImage = highlightedImage;
        _title = title;
    
        _imageButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [_imageButton setImage:_image forState:UIControlStateNormal];
        [_imageButton setBackgroundColor:[UIColor whiteColor]];

        
        if(_highlightedImage)
            [_imageButton setImage:_highlightedImage forState:UIControlStateHighlighted];
        
        [_imageButton setFrame:CGRectMake(0, 0,
                                          32.0,
                                          32.0)];
        
        [_imageButton.layer setCornerRadius:_imageButton.frame.size.height/2];
        _imageButton.clipsToBounds = YES;
        
        _label = [[UILabel alloc] initWithFrame:CGRectZero];
        [_label setLineBreakMode:NSLineBreakByClipping];
        
        [_label setText:_title];
        [_label setTextAlignment:NSTextAlignmentRight];

        if(font)
            [_label setFont:font];
//        CGSize labelSize = [_title sizeWithAttributes:@{NSAttributedString.Key.font : _label.font}];
        [_label setFont:[UIFont fontWithName:@"CircularStd-Book" size:14.0]];
        
        [_label setFrame:CGRectMake(0, 0, 116, 32)];
        
        CGRect frameContainer = _label.frame;
        frameContainer.size.width = 128.0f;
        
        _labelContainer = [[UIView alloc] initWithFrame:frameContainer];
        [_labelContainer setBackgroundColor:[UIColor whiteColor]];

        [_labelContainer addSubview:_label];
        [_labelContainer.layer setCornerRadius:4.0];
        [_labelContainer setClipsToBounds:YES];

        
        CGRect frame = CGRectMake(0, 0,
                                  _labelContainer.frame.size.width + kStackItemInternMargin + _imageButton.frame.size.width - 8,
                                  MAX(_labelContainer.frame.size.height, _imageButton.frame.size.height));
        [self setFrame:frame];
        
        _button = [UIButton buttonWithType:UIButtonTypeCustom];
        [_button setFrame:self.frame];
        [_button setAutoresizingMask:UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight];
        [_button addTarget:self action:@selector(didTouch:) forControlEvents:UIControlEventTouchUpInside];
        [_button addObserver:self forKeyPath:@"highlighted" options:NSKeyValueObservingOptionNew context:nil];
        [self setTitleColor:[UIColor blackColor]];
        [self addSubview:_labelContainer];
        [self addSubview:_imageButton];
        [self addSubview:_button];
        
        [self setLabelPosition:kStackMenuItemDefaultLabelPosition];
        _isExpanded = YES;
    }
    return self;
}


- (void)dealloc
{
    [_button removeObserver:self forKeyPath:@"highlighted"];
}


#pragma mark - Helpers

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary *)change context:(void *)context
{
    if([object isEqual:_button]) {
        if([keyPath isEqualToString:@"highlighted"]) {
            [_imageButton setHighlighted:[_button isHighlighted]];
        }
    }
}


#pragma mark - Customization

- (void)setLabelPosition:(UPStackMenuItemLabelPosition_e)labelPosition
{
    _labelPosition = labelPosition;
    
    switch (_labelPosition) {
        case UPStackMenuItemLabelPosition_left:
            [_labelContainer setCenter:CGPointMake(_labelContainer.frame.size.width/2, self.frame.size.height/2)];
            [_imageButton setCenter:CGPointMake(self.frame.size.width - _imageButton.frame.size.width/2, self.frame.size.height/2)];
            [_label setAutoresizingMask:UIViewAutoresizingFlexibleLeftMargin];
            break;
        case UPStackMenuItemLabelPosition_right:
            [_labelContainer setCenter:CGPointMake(self.frame.size.width - _labelContainer.frame.size.width/2, self.frame.size.height/2)];
            [_imageButton setCenter:CGPointMake(_imageButton.frame.size.width/2, self.frame.size.height/2)];
            [_label setAutoresizingMask:UIViewAutoresizingFlexibleLeftMargin];
            break;
    }
}

- (void)setTitleColor:(UIColor*)color
{
    [_label setTextColor:color];
}


#pragma mark - Accessors

- (CGPoint)itemCenter
{
    return _imageButton.center;
}

- (CGPoint)centerForItemCenter:(CGPoint)itemCenter
{
    return CGPointMake(itemCenter.x - (_imageButton.center.x - self.frame.size.width/2), itemCenter.y);
}


#pragma mark - Interactions

- (void)expandAnimated:(BOOL)animated withDuration:(NSTimeInterval)duration
{
    if(_isExpanded || _isAnimating)
        return;
    
    _isExpanded = YES;
    
    CGRect labelFrame = _labelContainer.frame;
    CGFloat x = 0;
    if(_labelPosition == UPStackMenuItemLabelPosition_right)
        x = self.frame.size.width - _label.frame.size.width;
    labelFrame.origin.x = x;
    labelFrame.size.width = _label.frame.size.width;
    
    if(animated) {
        _isAnimating = YES;
        [UIView animateWithDuration:duration delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
            [_labelContainer setFrame:labelFrame];
            [_label setAlpha:1.];
        } completion:^(BOOL finished) {
            _isAnimating = NO;
        }];
    }
    else {
        [_labelContainer setFrame:labelFrame];
        [_label setAlpha:1.];
    }
}

- (void)reduceAnimated:(BOOL)animated withDuration:(NSTimeInterval)duration
{
    if(!_isExpanded || _isAnimating)
        return;
    
    _isExpanded = NO;
    
    CGRect labelFrame = _labelContainer.frame;
    CGFloat x = 0;
    if(_labelPosition == UPStackMenuItemLabelPosition_left)
        x = self.frame.size.width;
    labelFrame.origin.x = x;
    labelFrame.size.width = 0;
    
    if(animated) {
        _isAnimating = YES;
        [UIView animateWithDuration:duration delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
            [_labelContainer setFrame:labelFrame];
            [_label setAlpha:0.];
        } completion:^(BOOL finished) {
            _isAnimating = NO;
        }];
    }
    else {
        [_labelContainer setFrame:labelFrame];
        [_label setAlpha:0.];
    }
}


#pragma mark - Actions

- (void)didTouch:(id)sender
{
    if(_delegate && [_delegate respondsToSelector:@selector(didTouchStackMenuItem:)])
        [_delegate didTouchStackMenuItem:self];
}

@end
