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

@Suite("UIView Width Anchor Min Constraints Tests")
@MainActor
struct UIViewWidthAnchorMinTests {

    @Test("Creates and activates a greaterThanOrEqual constant width constraint")
    func minWidthConstraint() {
        let view = UIView()

        let constraint = view.widthAnchor(min: 200, priority: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.relation == .greaterThanOrEqual)
        #expect(constraint.firstAnchor == view.widthAnchor)
        #expect(constraint.secondAnchor == nil) // Dimension constraints have no second anchor
        #expect(constraint.constant == 200)
        #expect(constraint.priority == .defaultHigh)
    }

    @Test("Applies absolute value correctly when negative value is provided for min width")
    func minWidthConstraintWithNegativeValue() {
        let view = UIView()

        // Passing a negative value verifies that `abs` handles it and keeps it positive
        let constraint = view.widthAnchor(min: -80)

        #expect(constraint.isActive)
        #expect(constraint.relation == .greaterThanOrEqual)
        #expect(constraint.constant == 80)
    }

    @Test("Chaining min width method successfully returns the view instance")
    func chainingMinWidthMethod() {
        let view = UIView()

        let returnedView = view.width(min: 120)

        #expect(returnedView === view)
    }
}
