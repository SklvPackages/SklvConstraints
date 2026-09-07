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

@Suite("NSLayoutConstraint Activation Tests")
@MainActor
struct NSLayoutConstraintActivationTests {

    @Test("Activates constraint between two sibling views and disables autoresizing masks")
    func siblingViewsActivation() {
        let parent = UIView()
        let view1 = UIView()
        let view2 = UIView()
        parent.addSubview(view1)
        parent.addSubview(view2)

        let constraint = view1.leadingAnchor.constraint(equalTo: view2.trailingAnchor)
        constraint.activate(with: .required)

        #expect(constraint.isActive)
        #expect(constraint.priority == .required)
        #expect(!view1.translatesAutoresizingMaskIntoConstraints)
        #expect(!view2.translatesAutoresizingMaskIntoConstraints)
    }

    @Test("Activates constraint between parent and child, preserving the parent's mask")
    func parentChildActivation() {
        let parent = UIView()
        let child = UIView()
        parent.addSubview(child)

        let constraint = child.topAnchor.constraint(equalTo: parent.topAnchor)
        constraint.activate(with: .defaultHigh)

        #expect(constraint.isActive)
        #expect(constraint.priority == .defaultHigh)
        #expect(!child.translatesAutoresizingMaskIntoConstraints)
        // Parent's mask should remain untouched
        #expect(parent.translatesAutoresizingMaskIntoConstraints)
    }

    @Test("Handles layout guides correctly without crashing")
    func layoutGuideHandling() {
        let view = UIView()
        let guide = UILayoutGuide()
        view.addLayoutGuide(guide)

        let constraint = view.topAnchor.constraint(equalTo: guide.topAnchor)
        constraint.activate(with: .defaultLow)

        #expect(constraint.isActive)
        #expect(constraint.priority == .defaultLow)
        #expect(!view.translatesAutoresizingMaskIntoConstraints)
    }
}
