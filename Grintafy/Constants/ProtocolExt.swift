//
//  ProtocolExt.swift
//  Grintafy
//
//  Created by CBL-MacMini on 22/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import Foundation


// MARK: - VideoTrimVc
protocol VideoCropDelegate: AnyObject {
    func cropVideo(url:URL)
}

extension VideoCropDelegate {
    func cropVideo(url:URL){}
}


// MARK: - ChallengeDetailVc
protocol ChallengeDetailDelegate: AnyObject {
    func voteCoinUpdate()
}

extension ChallengeDetailDelegate {
    func voteCoinUpdate(){}
}


// MARK: - FeedPageVc Delegate
protocol FeedPageVcDelegate: AnyObject {
    func voteCoinUpdate()
}

extension FeedPageVcDelegate {
    func voteCoinUpdate(){}
}
