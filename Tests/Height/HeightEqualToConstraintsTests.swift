//
//  Copyright (c) 2026 Andrew Sokolov
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in all
//  copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
//  SOFTWARE.

import Testing
import UIKit
@testable import SklvConstraints

@Suite("UIView Height Anchor Equal To View Constraints Tests")
@MainActor
struct UIViewHeightAnchorEqualToViewTests {

    @Test("Creates and activates an equal height constraint relative to another view")
    func equalHeightToViewConstraint() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let constraint = child1.heightAnchor(equalHeightTo: child2, multiplier: 0.5, priority: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.relation == .equal)
        #expect(constraint.firstAnchor == child1.heightAnchor)
        #expect(constraint.secondAnchor == child2.heightAnchor)
        #expect(constraint.multiplier == 0.5)
        #expect(constraint.priority == .defaultHigh)
    }

    @Test("Applies absolute value correctly when a negative multiplier is provided")
    func equalHeightToViewConstraintWithNegativeMultiplier() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        // Passing a negative multiplier verifies that `abs` handles it and keeps it positive
        let constraint = child1.heightAnchor(equalHeightTo: child2, multiplier: -2)

        #expect(constraint.isActive)
        #expect(constraint.relation == .equal)
        #expect(constraint.multiplier == 2)
    }

    @Test("Chaining equal height to view method successfully returns the view instance")
    func chainingEqualHeightToViewMethod() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let returnedView = child1.height(equalHeightTo: child2, multiplier: 1.5)

        #expect(returnedView === child1)
    }
}
