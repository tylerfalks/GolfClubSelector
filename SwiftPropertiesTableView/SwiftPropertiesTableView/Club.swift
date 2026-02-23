import Foundation

struct Club {
    let name: String
    let typicalCarry: Int
    let category: String
    let notes: String

    var carryText: String { "\(typicalCarry) yd" }  // computed property
}
