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

@Suite("UIView Safe Trailing Anchor Min Constraints Tests")
@MainActor
struct UIViewSafeTrailingAnchorMinTests {

    @Test("Creates and activates a lessThanOrEqual constraint to safe area leading anchor")
    func minSafeTrailingToLeadingConstraint() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let constraint = child1.safeTrailingAnchor(min: 10, toLeadingOf: child2, priority: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.relation == .lessThanOrEqual)
        #expect(constraint.firstItem === child1)
        #expect(constraint.secondItem === child2.safeAreaLayoutGuide)
        #expect(constraint.constant == -10)
        #expect(constraint.priority == .defaultHigh)
    }

    @Test("Creates and activates a lessThanOrEqual constraint to safe area trailing anchor with absolute value check")
    func minSafeTrailingToTrailingConstraintWithNegativeValue() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        // Passing a negative value verifies that `abs` logic correctly applies
        let constraint = child1.safeTrailingAnchor(min: -30, toTrailingOf: child2)

        #expect(constraint.isActive)
        #expect(constraint.relation == .lessThanOrEqual)
        #expect(constraint.firstItem === child1)
        #expect(constraint.secondItem === child2.safeAreaLayoutGuide)
        #expect(constraint.constant == -30)
    }

    @Test("Chaining min methods successfully returns the view instance")
    func chainingMinSafeTrailingMethods() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let returnedView1 = child1.safeTrailing(min: 15, toLeadingOf: child2)
        let returnedView2 = child1.safeTrailing(min: 15, toTrailingOf: child2)

        #expect(returnedView1 === child1)
        #expect(returnedView2 === child1)
    }

    @Test("Superview convenience min constraints activate correctly and handle missing superview")
    func minSafeSuperviewConstraints() {
        let parent = UIView()
        let child = UIView()

        // Fails gracefully without a superview
        #expect(child.safeTrailingAnchor(min: 10) == nil)

        parent.addSubview(child)

        let constraint = child.safeTrailingAnchor(min: 15)
        #expect(constraint != nil)
        #expect(constraint?.relation == .lessThanOrEqual)
        #expect(constraint?.constant == -15)
        #expect(constraint?.firstItem === child)
        #expect(constraint?.secondItem === parent.safeAreaLayoutGuide)

        let returnedView = child.safeTrailing(min: 20)
        #expect(returnedView === child)
    }
}
