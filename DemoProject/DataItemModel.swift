//
//  DataItemModel.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI      // Color

/// A model representing a single data item with a textual value and an associated color.
///
/// This struct conforms to `Identifiable`, providing a unique identifier for each instance.
/// It is useful in SwiftUI lists, grids, or any UI that requires distinct items with
/// visual styling.
///
/// - Properties:
///   - `id`: A unique identifier generated automatically using `UUID()`.  
///   - `text`: The string content of the data item.  
///   - `color`: A `SwiftUI.Color` used to style or display the item visually.
///
/// Example usage:
/// ```swift
/// let items = [
///     DataItemModel(text: "First", color: .red),
///     DataItemModel(text: "Second", color: .blue)
/// ]
/// ```
///
/// Because `DataItemModel` is a value type, it can be easily copied and passed around
/// without concern for reference semantics.
struct DataItemModel: Identifiable {
    let id = UUID()
    
    let text: LocalizedStringKey
    let color: Color
}
