//
//  Board.swift
//  Connect Four Game
//
//  Created by Umer Hammad on 7/19/26.
//

import Foundation
import UIKit

var board = [[BoardItem]]()

func resetBoard() {
    board.removeAll()
    for row in 0...5 {
        var rowArray = [BoardItem]()
        for column in 0...6 {
            let indexPath = IndexPath(item: column, section: row)
            rowArray.append(BoardItem(indexPath: indexPath, tile: .Empty))
        }
        board.append(rowArray)
    }
}

func getBoardItem(_ indexPath: IndexPath) -> BoardItem {
    board[indexPath.section][indexPath.item]
}

func getLowestEmptyBoardItem(_ column: Int) -> BoardItem? {
    for row in (0...5).reversed() {
        let boardItem = board[row][column]
        if boardItem.emptyTile() { return boardItem }
    }
    return nil
}

func updateBoardWithBoardItem(_ boardItem: BoardItem) {
    if let indexPath = boardItem.indexPath {
        board[indexPath.section][indexPath.item] = boardItem
    }
}

func boardIsFull() -> Bool {
    board.allSatisfy { row in row.allSatisfy { !$0.emptyTile() } }
}

func victoryAchieved() -> Bool {
    horizontalVictory() || verticalVictory() || diagonalVictory()
}

func diagonalVictory() -> Bool {
    for column in 0...board.count {
        if checkDiagonalColumn(column, true, true)  { return true }
        if checkDiagonalColumn(column, true, false)  { return true }
        if checkDiagonalColumn(column, false, true)  { return true }
        if checkDiagonalColumn(column, false, false) { return true }
    }
    return false
}

func checkDiagonalColumn(_ columnToCheck: Int, _ moveUp: Bool, _ reverseRows: Bool) -> Bool {
    var movingColumn = columnToCheck
    var consecutive = 0
    let rows = reverseRows ? Array(board.reversed()) : board
    for row in rows {
        if movingColumn >= 0 && movingColumn < row.count {
            if row[movingColumn].tile == currentTurnTile() {
                consecutive += 1
                if consecutive >= 4 { return true }
            } else {
                consecutive = 0
            }
            movingColumn = moveUp ? movingColumn + 1 : movingColumn - 1
        }
    }
    return false
}

func verticalVictory() -> Bool {
    for column in 0...board.count {
        if checkVerticalColumn(column) { return true }
    }
    return false
}

func checkVerticalColumn(_ columnToCheck: Int) -> Bool {
    var consecutive = 0
    for row in board {
        if row[columnToCheck].tile == currentTurnTile() {
            consecutive += 1
            if consecutive >= 4 { return true }
        } else {
            consecutive = 0
        }
    }
    return false
}

func horizontalVictory() -> Bool {
    for row in board {
        var consecutive = 0
        for column in row {
            if column.tile == currentTurnTile() {
                consecutive += 1
                if consecutive >= 4 { return true }
            } else {
                consecutive = 0
            }
        }
    }
    return false
}
