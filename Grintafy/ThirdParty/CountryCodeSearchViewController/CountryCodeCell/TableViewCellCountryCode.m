//
//  TableViewCellCountryCode.m
//  PezcadoVendor
//
//  Created by CodeBrew on 2/22/17.
//  Copyright © 2017 CodeBrew. All rights reserved.
//

#import "TableViewCellCountryCode.h"
#import "Grintafy-Swift.h"

@implementation TableViewCellCountryCode

-(void)configureCell:(id)model indexPath:(NSIndexPath *) indexPath{
    
    NSDictionary *dict = (NSDictionary*)model;
    
    _lblCountryCode.text = [dict valueForKey:@"dial_code"];
    
    _lblCountryName.text = [dict valueForKey:@"name"];
    
    _imgViewCountry.image = [UIImage imageNamed:[[dict valueForKey:@"code"] lowercaseString]];
    
    
    self.backgroundColor = AppMode.isDarkMode ? [UIColor colorWithDisplayP3Red:41/255 green:41/255 blue:41/255 alpha:1] : [UIColor whiteColor];
    _lblCountryCode.textColor = AppMode.isDarkMode ? [UIColor whiteColor] : [UIColor blackColor];
    _lblCountryName.textColor = AppMode.isDarkMode ? [UIColor whiteColor] : [UIColor blackColor];
}
@end
