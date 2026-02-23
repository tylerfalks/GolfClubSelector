import UIKit

final class ListViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!

    private let clubs = ClubStore.shared.clubs
    private var selectedClub: Club?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Clubs"
        tableView.dataSource = self
        tableView.delegate = self
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "ShowClubDetail",
           let detailVC = segue.destination as? DetailViewController {
            detailVC.club = selectedClub
        }
    }
}

extension ListViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        clubs.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "ClubCell", for: indexPath)
        let club = clubs[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = club.name
        content.secondaryText = "\(club.category) • \(club.carryText)"
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        return cell
    }
}

extension ListViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedClub = clubs[indexPath.row]
        performSegue(withIdentifier: "ShowClubDetail", sender: self)
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
