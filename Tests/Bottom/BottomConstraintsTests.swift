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

@Suite("UIView Bottom Anchor Constraints Tests")
@MainActor
struct UIViewBottomAnchorTests {

    @Test("Creates and activates a constraint between the bottom and top anchors")
    func bottomToTopConstraint() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let constraint = child1.bottomAnchor(10, toTopOf: child2, priority: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.constant == -10)
        #expect(constraint.priority == .defaultHigh)
    }

    @Test("Applies absolute value correctly when negative value is provided")
    func bottomToBottomConstraintWithNegativeValue() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        // Passing a negative value to verify that `abs` handles it and negates it correctly
        let constraint = child1.bottomAnchor(-20, toBottomOf: child2)

        #expect(constraint.isActive)
        #expect(constraint.constant == -20)
    }

    @Test("Chaining methods successfully return the view instance")
    func chainingBottomMethods() {
        let parent = UIView()
        let child1 = UIView()
        let child2 = UIView()
        parent.addSubview(child1)
        parent.addSubview(child2)

        let returnedView1 = child1.bottom(15, toTopOf: child2)
        let returnedView2 = child1.bottom(15, toBottomOf: child2)

        #expect(returnedView1 === child1)
        #expect(returnedView2 === child1)
    }

    @Test("Superview convenience constraints activate correctly and fail gracefully")
    func superviewConstraints() {
        let parent = UIView()
        let child = UIView()

        // Should return nil if there is no superview
        #expect(child.bottomAnchor(10) == nil)

        parent.addSubview(child)

        let constraint = child.bottomAnchor(15)
        #expect(constraint != nil)
        #expect(constraint?.constant == -15)
        #expect(constraint?.firstItem === child)
        #expect(constraint?.secondItem === parent)

        let returnedView = child.bottom(20)
        #expect(returnedView === child)
    }
}
