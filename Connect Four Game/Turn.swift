//
//  Turn.swift
//  Connect Four Game
//
//  Created by Umer Hammad on 7/19/26.
//

import Foundation
import UIKit

enum Turn {
    case Red
    case Yellow
}

var currentTurn = Turn.Yellow
var player1Name = "Yellow"
var player2Name = "Red"

func toggleTurn(_ turnImage: UIImageView, _ turnLabel: UILabel) {
    if yellowTurn() {
        currentTurn = Turn.Red
        turnImage.tintColor = .red
        turnLabel.text = "\(player2Name)'s Turn"
    } else {
        currentTurn = Turn.Yellow
        turnImage.tintColor = .systemYellow
        turnLabel.text = "\(player1Name)'s Turn"
    }
}

func yellowTurn() -> Bool { currentTurn == Turn.Yellow }
func redTurn() -> Bool { currentTurn == Turn.Red }

func currentTurnTile() -> Tile {
    yellowTurn() ? Tile.Yellow : Tile.Red
}

func currentTurnColor() -> UIColor {
    yellowTurn() ? .systemYellow : .red
}

func currentTurnVictoryMessage() -> String {
    yellowTurn() ? "\(player1Name) Wins!" : "\(player2Name) Wins!"
}
