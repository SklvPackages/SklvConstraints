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

import UIKit

@MainActor
extension NSLayoutConstraint {
    /// Activates the constraint with a specific layout priority and automatically disables
    /// `translatesAutoresizingMaskIntoConstraints` for the child views involved.
    ///
    /// - Parameter priority: The layout priority to apply to the constraint.
    /// - Returns: The activated `NSLayoutConstraint` instance.
    @discardableResult
    func activate(with priority: UILayoutPriority) -> NSLayoutConstraint {
        self.priority = priority

        if let firstView = firstItem as? UIView {
            if let secondView = secondItem as? UIView {
                // Check if views are in a parent-child relationship to avoid disabling the parent's mask.
                if firstView !== secondView.superview {
                    firstView.translatesAutoresizingMaskIntoConstraints = false
                }
                if secondView !== firstView.superview {
                    secondView.translatesAutoresizingMaskIntoConstraints = false
                }
            } else {
                // If the second item is not a view (e.g., a layout guide), just disable the first view's mask.
                firstView.translatesAutoresizingMaskIntoConstraints = false
            }

            isActive = true
        }

        return self
    }
}
