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
    /// Constrains the height of the current view to its own width, scaled by the specified aspect ratio.
    /// Acts as an aspect ratio constraint (e.g., a ratio of 2.0 means height is twice the width).
    ///
    /// - Parameters:
    ///   - value: The aspect ratio multiplier. The absolute value is used to prevent negative multipliers, which are invalid for size constraints.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The activated `NSLayoutConstraint`.
    @discardableResult
    public func heightToWidthAnchor(
        aspectRatio value: CGFloat,
        priority: UILayoutPriority = .required
    ) -> NSLayoutConstraint {
        heightAnchor
            .constraint(equalTo: widthAnchor, multiplier: abs(value))
            .activate(with: priority)
    }

    /// Constrains the height of the current view to its own width, scaled by the specified aspect ratio, returning the view itself for chaining.
    ///
    /// - Parameters:
    ///   - value: The aspect ratio multiplier.
    ///   - priority: The layout priority. Defaults to `.required`.
    /// - Returns: The current `UIView` instance.
    @discardableResult
    public func heightToWidth(
        aspectRatio value: CGFloat,
        priority: UILayoutPriority = .required
    ) -> UIView {
        heightToWidthAnchor(aspectRatio: value, priority: priority)
        return self
    }
}
