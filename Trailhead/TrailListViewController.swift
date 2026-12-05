import UIKit

final class TrailListViewController: UICollectionViewController {
    private let store: TrailStore
    private var dataSource: UICollectionViewDiffableDataSource<Int, Trail.ID>!

    init(store: TrailStore) {
        self.store = store
        let layout = UICollectionViewCompositionalLayout.list(
            using: UICollectionLayoutListConfiguration(appearance: .insetGrouped)
        )
        super.init(collectionViewLayout: layout)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Trails"
        navigationController?.navigationBar.prefersLargeTitles = true
        let registration = UICollectionView.CellRegistration<UICollectionViewListCell, Trail.ID> {
            [weak self] cell, _, id in
            guard let self, let trail = self.store.trail(id) else { return }
            self.configure(cell, with: trail)
        }
        dataSource = UICollectionViewDiffableDataSource(collectionView: collectionView) {
            collectionView, indexPath, id in
            collectionView.dequeueConfiguredReusableCell(using: registration, for: indexPath, item: id)
        }
        applySnapshot()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reloadVisible()
    }

    func configure(_ cell: UICollectionViewListCell, with trail: Trail) {
        var content = cell.defaultContentConfiguration()
        content.text = trail.name
        content.secondaryText = "\(trail.region) · \(String(format: "%.1f", trail.lengthKm)) km"
        content.image = UIImage(systemName: trail.done ? "checkmark.circle.fill" : "circle")
        content.imageProperties.tintColor = trail.done ? .systemGreen : .tertiaryLabel
        cell.contentConfiguration = content
        cell.accessories = [.label(text: trail.difficulty.rawValue), .disclosureIndicator()]
    }

    private func applySnapshot() {
        var snapshot = NSDiffableDataSourceSnapshot<Int, Trail.ID>()
        snapshot.appendSections([0])
        snapshot.appendItems(store.trails.map(\.id))
        dataSource.apply(snapshot, animatingDifferences: false)
    }

    private func reloadVisible() {
        guard dataSource != nil else { return }
        var snapshot = dataSource.snapshot()
        snapshot.reconfigureItems(snapshot.itemIdentifiers)
        dataSource.apply(snapshot, animatingDifferences: false)
    }

    override func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let id = dataSource.itemIdentifier(for: indexPath) else { return }
        collectionView.deselectItem(at: indexPath, animated: true)
        navigationController?.pushViewController(TrailDetailViewController(store: store, trailID: id), animated: true)
    }
}
