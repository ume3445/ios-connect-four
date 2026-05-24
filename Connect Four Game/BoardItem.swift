//
//  BoardItem.swift
//  Connect Four Game
//
//  Created by Umer Hammad on 7/19/26.
//

import Foundation
import UIKit

enum Tile {
    case Red
    case Yellow
    case Empty
}

struct BoardItem {
    var indexPath: IndexPath!
    var tile: Tile!

    func yellowTile() -> Bool { tile == .Yellow }
    func redTile() -> Bool { tile == .Red }
    func emptyTile() -> Bool { tile == .Empty }

    func tileColor() -> UIColor {
        if redTile() { return .red }
        if yellowTile() { return .systemYellow }
        return .white
    }
}
