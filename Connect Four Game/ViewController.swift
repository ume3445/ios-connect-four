//
//  ViewController.swift
//  Connect Four Game
//
//  Created by Umer Hammad on 7/19/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource {
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var turnImage: UIImageView!

    var redScore = 0
    var yellowScore = 0
    var turnLabel = UILabel()
    var hasPromptedForNames = false

    override func viewDidLoad() {
        super.viewDidLoad()
        resetBoard()
        setCellWidthHeight()
        setupTurnLabel()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !hasPromptedForNames else { return }
        hasPromptedForNames = true
        promptForNames()
    }

    func setupTurnLabel() {
        turnLabel.translatesAutoresizingMaskIntoConstraints = false
        turnLabel.textAlignment = .center
        turnLabel.font = .systemFont(ofSize: 16, weight: .medium)
        view.addSubview(turnLabel)
        NSLayoutConstraint.activate([
            turnLabel.centerXAnchor.constraint(equalTo: turnImage.centerXAnchor),
            turnLabel.topAnchor.constraint(equalTo: turnImage.bottomAnchor, constant: 4)
        ])
        turnLabel.text = "\(player1Name)'s Turn"
    }

    func promptForNames() {
        let alert = UIAlertController(title: "Connect Four", message: "Enter player names", preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "Player 1 (Yellow)" }
        alert.addTextField { $0.placeholder = "Player 2 (Red)" }
        alert.addAction(UIAlertAction(title: "Start", style: .default) { [weak self] _ in
            let p1 = alert.textFields?[0].text?.trimmingCharacters(in: .whitespaces)
            let p2 = alert.textFields?[1].text?.trimmingCharacters(in: .whitespaces)
            player1Name = (p1?.isEmpty == false) ? p1! : "Yellow"
            player2Name = (p2?.isEmpty == false) ? p2! : "Red"
            currentTurn = Turn.Yellow
            self?.turnImage.tintColor = .systemYellow
            self?.turnLabel.text = "\(player1Name)'s Turn"
        })
        present(alert, animated: true)
    }

    func setCellWidthHeight() {
        let width = collectionView.frame.size.width / 9
        let height = collectionView.frame.size.height / 6
        let flowLayout = collectionView.collectionViewLayout as! UICollectionViewFlowLayout
        flowLayout.itemSize = CGSize(width: width, height: height)
    }

    func numberOfSections(in cv: UICollectionView) -> Int {
        board.count
    }

    func collectionView(_ cv: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        board[section].count
    }

    func collectionView(_ cv: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = cv.dequeueReusableCell(withReuseIdentifier: "idCell", for: indexPath) as! BoardCell
        cell.image.tintColor = getBoardItem(indexPath).tileColor()
        return cell
    }

    func collectionView(_ cv: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let column = indexPath.item
        guard var boardItem = getLowestEmptyBoardItem(column) else { return }

        boardItem.tile = currentTurnTile()
        updateBoardWithBoardItem(boardItem)

        if let cell = collectionView.cellForItem(at: boardItem.indexPath) as? BoardCell {
            cell.image.tintColor = currentTurnColor()
        } else {
            collectionView.reloadItems(at: [boardItem.indexPath])
        }

        if victoryAchieved() {
            if yellowTurn() { yellowScore += 1 } else { redScore += 1 }
            resultAlert(currentTurnVictoryMessage())
            return
        }

        if boardIsFull() {
            resultAlert("Draw")
            return
        }

        toggleTurn(turnImage, turnLabel)
    }

    func resultAlert(_ title: String) {
        let message = "\n\(player1Name): \(yellowScore)\n\n\(player2Name): \(redScore)"
        let ac = UIAlertController(title: title, message: message, preferredStyle: .actionSheet)
        ac.addAction(UIAlertAction(title: "Reset", style: .default) { [weak self] _ in
            resetBoard()
            currentTurn = Turn.Yellow
            self?.turnImage.tintColor = .systemYellow
            self?.turnLabel.text = "\(player1Name)'s Turn"
            self?.resetCells()
        })
        present(ac, animated: true)
    }

    func resetCells() {
        for cell in collectionView.visibleCells as! [BoardCell] {
            cell.image.tintColor = .white
        }
    }
}
