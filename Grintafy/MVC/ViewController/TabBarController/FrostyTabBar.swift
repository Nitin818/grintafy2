//
//  FrostyTabBar.swift
//  SO-33819852
//
//  Copyright © 2017, 2018 Xavier Schott
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in
//  all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
//  THE SOFTWARE.
//

import UIKit

class FrostyTabBar: UITabBar {
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        
        // Create a blur effect
//        let blurEffect = UIBlurEffect(style: .dark)
        let blurEffect = UIBlurEffect(style: .systemUltraThinMaterialDark)
        
        // Create a visual effect view with the blur effect
        let blurView = UIVisualEffectView(effect: blurEffect)
        blurView.frame = self.bounds
        blurView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
//        let vieww = UIView()
//        vieww.frame = self.bounds
//        vieww.autoresizingMask = [.flexibleWidth, .flexibleHeight]
//        vieww.backgroundColor = UIColor(hexString: "0D2712").withAlphaComponent(0.4)
        // Add the blur view to the tabBar
        self.insertSubview(blurView, at: 0)
        //self.insertSubview(vieww, at: 0)
    }
}
