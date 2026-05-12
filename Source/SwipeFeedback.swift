//
//  SwipeFeedback.swift
//
//  Created by Jeremy Koch
//  Copyright © 2017 Jeremy Koch. All rights reserved.
//

import UIKit

@MainActor final class SwipeFeedback {
    enum Style {
        case light
        case medium
        case heavy
    }
    
    private var feedbackGenerator: UIImpactFeedbackGenerator?
    
    init(style: Style) {
        switch style {
        case .light:
            feedbackGenerator = UIImpactFeedbackGenerator(style: .light)
        case .medium:
            feedbackGenerator = UIImpactFeedbackGenerator(style: .medium)
        case .heavy:
            feedbackGenerator = UIImpactFeedbackGenerator(style: .heavy)
        }
    }
    
    func prepare() {
        feedbackGenerator?.prepare()
    }
    
    func impactOccurred() {
        feedbackGenerator?.impactOccurred()
    }
}

