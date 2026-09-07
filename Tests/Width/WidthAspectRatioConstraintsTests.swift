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

@Suite("UIView Width to Height Anchor Constraints Tests")
@MainActor
struct UIViewWidthToHeightAnchorTests {

    @Test("Creates and activates a width to height aspect ratio constraint")
    func widthToHeightConstraint() {
        let view = UIView()

        let constraint = view.widthToHeightAnchor(aspectRatio: 2.0, priority: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.relation == .equal)
        #expect(constraint.firstAnchor == view.widthAnchor)
        #expect(constraint.secondAnchor == view.heightAnchor)
        #expect(constraint.multiplier == 2.0)
        #expect(constraint.priority == .defaultHigh)
    }

    @Test("Applies absolute value correctly when a negative aspect ratio is provided")
    func widthToHeightConstraintWithNegativeRatio() {
        let view = UIView()

        // Passing a negative multiplier verifies that `abs` handles it and keeps it positive
        let constraint = view.widthToHeightAnchor(aspectRatio: -0.75)

        #expect(constraint.isActive)
        #expect(constraint.relation == .equal)
        #expect(constraint.firstAnchor == view.widthAnchor)
        #expect(constraint.secondAnchor == view.heightAnchor)
        #expect(constraint.multiplier == 0.75)
    }

    @Test("Chaining width to height method successfully returns the view instance")
    func chainingWidthToHeightMethod() {
        let view = UIView()

        let returnedView = view.widthToHeight(aspectRatio: 1.5)

        #expect(returnedView === view)
    }
}
