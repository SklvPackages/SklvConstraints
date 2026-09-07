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

@Suite("UIView Safe Center Y Anchor Constraints Tests")
@MainActor
struct UIViewSafeCenterYAnchorTests {

    @Test("Creates and activates a constraint to the safe area center Y anchor")
    func safeCenterYToCenterConstraint() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let constraint = child1.safeCenterYAnchor(10, toCenterOf: child2, priority: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.firstAnchor == child1.centerYAnchor)
        #expect(constraint.secondAnchor == child2.safeAreaLayoutGuide.centerYAnchor)
        #expect(constraint.constant == 10)
        #expect(constraint.priority == .defaultHigh)
    }

    @Test("Applies absolute value correctly when negative value is provided for safe area center Y")
    func safeCenterYToCenterConstraintWithNegativeValue() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        // Passing a negative value verifies that `abs` handles it and keeps it positive
        let constraint = child1.safeCenterYAnchor(-20, toCenterOf: child2)

        #expect(constraint.isActive)
        #expect(constraint.constant == 20)
    }

    @Test("Chaining safe center Y methods successfully returns the view instance")
    func chainingSafeCenterYMethods() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let returnedView = child1.safeCenterY(15, toCenterOf: child2)

        #expect(returnedView === child1)
    }

    @Test("Superview convenience safe center Y constraints activate correctly and handle missing superview")
    func safeSuperviewCenterYConstraints() {
        let parent = UIView()
        let child = UIView()

        // Fails gracefully without a superview
        #expect(child.safeCenterYAnchor(10) == nil)

        parent.addSubview(child)

        let constraint = child.safeCenterYAnchor(15)
        #expect(constraint != nil)
        #expect(constraint?.constant == 15)
        #expect(constraint?.firstItem === child)
        #expect(constraint?.secondItem === parent.safeAreaLayoutGuide)

        let returnedView = child.safeCenterY(20)
        #expect(returnedView === child)
    }
}
