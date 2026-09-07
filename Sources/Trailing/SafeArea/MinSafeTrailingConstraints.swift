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
    /// Constrains the trailing anchor of the current view to be less than or equal to the leading anchor of the specified view's safe area layout guide.
    /// Acts as a minimum offset limit (ensuring the view is at least a certain distance backwards/inwards).
    ///
    /// - Parameters:
    ///   - value: The minimum offset value. The absolute value is used and subtracted to ensure correct directional placement.
    ///   - view: The target view whose safe area layout guide will be used.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The activated `NSLayoutConstraint`.
    @discardableResult
    public func safeTrailingAnchor(
        min value: CGFloat,
        toLeadingOf view: UIView,
        priority: UILayoutPriority = .required
    ) -> NSLayoutConstraint {
        trailingAnchor
            .constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.leadingAnchor, constant: -abs(value))
            .activate(with: priority)
    }

    /// Constrains the trailing anchor of the current view to be less than or equal to the trailing anchor of the specified view's safe area layout guide.
    /// Acts as a minimum inset limit.
    ///
    /// - Parameters:
    ///   - value: The minimum inset value. The absolute value is used and subtracted to ensure correct directional placement.
    ///   - view: The target view whose safe area layout guide will be used.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The activated `NSLayoutConstraint`.
    @discardableResult
    public func safeTrailingAnchor(
        min value: CGFloat,
        toTrailingOf view: UIView,
        priority: UILayoutPriority = .required
    ) -> NSLayoutConstraint {
        trailingAnchor
            .constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -abs(value))
            .activate(with: priority)
    }

    /// Constrains the trailing anchor of the current view to be less than or equal to the leading anchor of the specified view's safe area layout guide, returning the view itself for chaining.
    ///
    /// - Parameters:
    ///   - value: The minimum offset value.
    ///   - view: The target view whose safe area layout guide will be used.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The current `UIView` instance.
    @discardableResult
    public func safeTrailing(
        min value: CGFloat,
        toLeadingOf view: UIView,
        priority: UILayoutPriority = .required
    ) -> UIView {
        safeTrailingAnchor(min: value, toLeadingOf: view, priority: priority)
        return self
    }

    /// Constrains the trailing anchor of the current view to be less than or equal to the trailing anchor of the specified view's safe area layout guide, returning the view itself for chaining.
    ///
    /// - Parameters:
    ///   - value: The minimum inset value.
    ///   - view: The target view whose safe area layout guide will be used.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The current `UIView` instance.
    @discardableResult
    public func safeTrailing(
        min value: CGFloat,
        toTrailingOf view: UIView,
        priority: UILayoutPriority = .required
    ) -> UIView {
        safeTrailingAnchor(min: value, toTrailingOf: view, priority: priority)
        return self
    }
}

@MainActor
extension UIView {
    /// Constrains the trailing anchor of the current view to be less than or equal to the trailing anchor of its superview's safe area layout guide.
    ///
    /// - Parameters:
    ///   - value: The minimum inset value.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The activated `NSLayoutConstraint`, or `nil` if the view has no superview.
    @discardableResult
    public func safeTrailingAnchor(
        min value: CGFloat,
        priority: UILayoutPriority = .required
    ) -> NSLayoutConstraint? {
        guard let view = superview else { return nil }
        return safeTrailingAnchor(min: value, toTrailingOf: view, priority: priority)
    }

    /// Constrains the trailing anchor of the current view to be less than or equal to the trailing anchor of its superview's safe area layout guide, returning the view itself for chaining.
    ///
    /// - Parameters:
    ///   - value: The minimum inset value.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The current `UIView` instance.
    @discardableResult
    public func safeTrailing(
        min value: CGFloat,
        priority: UILayoutPriority = .required
    ) -> UIView {
        safeTrailingAnchor(min: value, priority: priority)
        return self
    }
}
