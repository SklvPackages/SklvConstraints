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

@Suite("UIView Height Anchor Min Constraints Tests")
@MainActor
struct UIViewHeightAnchorMinTests {

    @Test("Creates and activates a greaterThanOrEqual constant height constraint")
    func minHeightConstraint() {
        let view = UIView()

        let constraint = view.heightAnchor(min: 100, priority: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.relation == .greaterThanOrEqual)
        #expect(constraint.firstAnchor == view.heightAnchor)
        #expect(constraint.secondAnchor == nil) // Dimension constraints have no second anchor
        #expect(constraint.constant == 100)
        #expect(constraint.priority == .defaultHigh)
    }

    @Test("Applies absolute value correctly when negative value is provided for min height")
    func minHeightConstraintWithNegativeValue() {
        let view = UIView()

        // Passing a negative value verifies that `abs` handles it and keeps it positive
        let constraint = view.heightAnchor(min: -60)

        #expect(constraint.isActive)
        #expect(constraint.relation == .greaterThanOrEqual)
        #expect(constraint.constant == 60)
    }

    @Test("Chaining min height method successfully returns the view instance")
    func chainingMinHeightMethod() {
        let view = UIView()

        let returnedView = view.height(min: 80)

        #expect(returnedView === view)
    }
}
