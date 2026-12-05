import Foundation

struct Trail: Hashable, Identifiable {
    enum Difficulty: String, CaseIterable {
        case easy = "Easy"
        case moderate = "Moderate"
        case hard = "Hard"
    }

    let id: UUID
    var name: String
    var region: String
    var lengthKm: Double
    var climbM: Int
    var difficulty: Difficulty
    var done: Bool
}

final class TrailStore {
    private(set) var trails: [Trail] = [
        Trail(id: UUID(), name: "Eagle Ridge Loop", region: "Cascades", lengthKm: 8.4, climbM: 520, difficulty: .moderate, done: true),
        Trail(id: UUID(), name: "Lakeshore Path", region: "Lake District", lengthKm: 5.1, climbM: 60, difficulty: .easy, done: false),
        Trail(id: UUID(), name: "Granite Stairs", region: "Sierra", lengthKm: 12.7, climbM: 1180, difficulty: .hard, done: false),
        Trail(id: UUID(), name: "Fern Gully", region: "Olympic", lengthKm: 3.2, climbM: 90, difficulty: .easy, done: true),
        Trail(id: UUID(), name: "Summit Traverse", region: "Rockies", lengthKm: 18.9, climbM: 1640, difficulty: .hard, done: false),
        Trail(id: UUID(), name: "Old Mill Trail", region: "Blue Ridge", lengthKm: 6.6, climbM: 210, difficulty: .moderate, done: false),
    ]

    func toggleDone(_ id: Trail.ID) {
        guard let index = trails.firstIndex(where: { $0.id == id }) else { return }
        trails[index].done.toggle()
    }

    func trail(_ id: Trail.ID) -> Trail? {
        trails.first { $0.id == id }
    }
}
