import UIKit

final class DetailViewController: UIViewController {

    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var carryLabel: UILabel!
    @IBOutlet private weak var notesLabel: UILabel!

    var club: Club?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Details"

        guard let club else { return }
        nameLabel.text = club.name
        carryLabel.text = "Typical Carry: \(club.carryText)"
        notesLabel.text = club.notes
        notesLabel.numberOfLines = 0
    }
}
