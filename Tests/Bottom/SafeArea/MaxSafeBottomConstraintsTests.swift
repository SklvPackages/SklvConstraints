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

@Suite("UIView Safe Bottom Anchor Max Constraints Tests")
@MainActor
struct UIViewSafeBottomAnchorMaxTests {

    @Test("Creates and activates a greaterThanOrEqual constraint to safe area top anchor")
    func maxSafeBottomToTopConstraint() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let constraint = child1.safeBottomAnchor(max: 10, toTopOf: child2, priority: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.relation == .greaterThanOrEqual)
        #expect(constraint.firstItem === child1)
        #expect(constraint.secondItem === child2.safeAreaLayoutGuide)
        #expect(constraint.constant == -10)
        #expect(constraint.priority == .defaultHigh)
    }

    @Test("Creates and activates a greaterThanOrEqual constraint to safe area bottom anchor with negative value check")
    func maxSafeBottomToBottomConstraintWithNegativeValue() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        // Passing a negative value verifies that `abs` logic correctly applies
        let constraint = child1.safeBottomAnchor(max: -25, toBottomOf: child2)

        #expect(constraint.isActive)
        #expect(constraint.relation == .greaterThanOrEqual)
        #expect(constraint.firstItem === child1)
        #expect(constraint.secondItem === child2.safeAreaLayoutGuide)
        #expect(constraint.constant == -25)
    }

    @Test("Chaining max safe bottom methods successfully returns the view instance")
    func chainingMaxSafeBottomMethods() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let returnedView1 = child1.safeBottom(max: 15, toTopOf: child2)
        let returnedView2 = child1.safeBottom(max: 15, toBottomOf: child2)

        #expect(returnedView1 === child1)
        #expect(returnedView2 === child1)
    }

    @Test("Superview convenience max safe constraints activate correctly and handle missing superview")
    func maxSafeSuperviewConstraints() {
        let parent = UIView()
        let child = UIView()

        // Fails gracefully without a superview
        #expect(child.safeBottomAnchor(max: 10) == nil)

        parent.addSubview(child)

        let constraint = child.safeBottomAnchor(max: 15)
        #expect(constraint != nil)
        #expect(constraint?.relation == .greaterThanOrEqual)
        #expect(constraint?.constant == -15)
        #expect(constraint?.firstItem === child)
        #expect(constraint?.secondItem === parent.safeAreaLayoutGuide)

        let returnedView = child.safeBottom(max: 20)
        #expect(returnedView === child)
    }
}
