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
extension UIView {
    /// Constrains the top anchor of the current view to be greater than or equal to the bottom anchor of the specified view's safe area layout guide.
    /// Acts as a minimum offset limit (ensuring the view is pushed down by at least the specified value).
    ///
    /// - Parameters:
    ///   - value: The minimum offset value. The absolute value is used to ensure a downward offset.
    ///   - view: The target view whose safe area layout guide will be used.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The activated `NSLayoutConstraint`.
    @discardableResult
    public func safeTopAnchor(
        min value: CGFloat,
        toBottomOf view: UIView,
        priority: UILayoutPriority = .required
    ) -> NSLayoutConstraint {
        topAnchor
            .constraint(greaterThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: abs(value))
            .activate(with: priority)
    }

    /// Constrains the top anchor of the current view to be greater than or equal to the top anchor of the specified view's safe area layout guide.
    /// Acts as a minimum inset limit (ensuring the view is pushed down by at least the specified value from the safe area top).
    ///
    /// - Parameters:
    ///   - value: The minimum inset value. The absolute value is used to ensure a downward offset.
    ///   - view: The target view whose safe area layout guide will be used.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The activated `NSLayoutConstraint`.
    @discardableResult
    public func safeTopAnchor(
        min value: CGFloat,
        toTopOf view: UIView,
        priority: UILayoutPriority = .required
    ) -> NSLayoutConstraint {
        topAnchor
            .constraint(greaterThanOrEqualTo: view.safeAreaLayoutGuide.topAnchor, constant: abs(value))
            .activate(with: priority)
    }

    /// Constrains the top anchor of the current view to be greater than or equal to the bottom anchor of the specified view's safe area layout guide, returning the view itself for chaining.
    ///
    /// - Parameters:
    ///   - value: The minimum offset value.
    ///   - view: The target view whose safe area layout guide will be used.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The current `UIView` instance.
    @discardableResult
    public func safeTop(
        min value: CGFloat,
        toBottomOf view: UIView,
        priority: UILayoutPriority = .required
    ) -> UIView {
        safeTopAnchor(min: value, toBottomOf: view, priority: priority)
        return self
    }

    /// Constrains the top anchor of the current view to be greater than or equal to the top anchor of the specified view's safe area layout guide, returning the view itself for chaining.
    ///
    /// - Parameters:
    ///   - value: The minimum inset value.
    ///   - view: The target view whose safe area layout guide will be used.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The current `UIView` instance.
    @discardableResult
    public func safeTop(
        min value: CGFloat,
        toTopOf view: UIView,
        priority: UILayoutPriority = .required
    ) -> UIView {
        safeTopAnchor(min: value, toTopOf: view, priority: priority)
        return self
    }
}

@MainActor
extension UIView {
    /// Constrains the top anchor of the current view to be greater than or equal to the top anchor of its superview's safe area layout guide.
    ///
    /// - Parameters:
    ///   - value: The minimum inset value.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The activated `NSLayoutConstraint`, or `nil` if the view has no superview.
    @discardableResult
    public func safeTopAnchor(
        min value: CGFloat,
        priority: UILayoutPriority = .required
    ) -> NSLayoutConstraint? {
        guard let view = superview else { return nil }
        return safeTopAnchor(min: value, toTopOf: view, priority: priority)
    }

    /// Constrains the top anchor of the current view to be greater than or equal to the top anchor of its superview's safe area layout guide, returning the view itself for chaining.
    ///
    /// - Parameters:
    ///   - value: The minimum inset value.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The current `UIView` instance.
    @discardableResult
    public func safeTop(
        min value: CGFloat,
        priority: UILayoutPriority = .required
    ) -> UIView {
        safeTopAnchor(min: value, priority: priority)
        return self
    }
}
