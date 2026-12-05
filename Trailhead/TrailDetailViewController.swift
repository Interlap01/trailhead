import UIKit

final class TrailDetailViewController: UIViewController {
    private let store: TrailStore
    private let trailID: Trail.ID
    private let stack = UIStackView()
    private let doneButton = UIButton(configuration: .filled())

    init(store: TrailStore, trailID: Trail.ID) {
        self.store = store
        self.trailID = trailID
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        navigationItem.largeTitleDisplayMode = .never

        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        doneButton.addAction(UIAction { [weak self] _ in self?.toggleDone() }, for: .primaryActionTriggered)
        render()
    }

    private func toggleDone() {
        store.toggleDone(trailID)
        render()
    }

    func render() {
        guard let trail = store.trail(trailID) else { return }
        title = trail.name
        stack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        stack.addArrangedSubview(statRow("Region", trail.region))
        stack.addArrangedSubview(statRow("Length", String(format: "%.1f km", trail.lengthKm)))
        stack.addArrangedSubview(statRow("Climb", "\(trail.climbM) m"))
        stack.addArrangedSubview(statRow("Difficulty", trail.difficulty.rawValue))

        doneButton.configuration?.title = trail.done ? "Mark as not done" : "Mark as done"
        doneButton.configuration?.baseBackgroundColor = trail.done ? .systemGray : .systemGreen
        stack.addArrangedSubview(doneButton)
    }

    private func statRow(_ label: String, _ value: String) -> UIView {
        let name = UILabel()
        name.text = label
        name.textColor = .secondaryLabel
        let detail = UILabel()
        detail.text = value
        detail.font = .preferredFont(forTextStyle: .headline)
        detail.textAlignment = .right
        let row = UIStackView(arrangedSubviews: [name, detail])
        row.axis = .horizontal
        return row
    }
}
