import Foundation

enum Platform: String, CaseIterable {
    case web = "Web"
    case mobile = "Mobile"
    case desktop = "Desktop"
    case backend = "Backend"
    case systems = "Systems"
    case dataAI = "Data / AI"

    var icon: String {
        switch self {
        case .web:     return "globe"
        case .mobile:  return "iphone"
        case .desktop: return "desktopcomputer"
        case .backend: return "server.rack"
        case .systems: return "cpu"
        case .dataAI:  return "brain"
        }
    }
}

class ProgrammingLanguage: Identifiable {
    let id = UUID()
    let name: String
    let platforms: [Platform]
    let rating: Double
    let description: String
    let image: String
    let minSalary: Double
    let maxSalary: Double

    init(
        name: String,
        platforms: [Platform],
        rating: Double,
        description: String,
        image: String,
        minSalary: Double,
        maxSalary: Double
    ) {
        self.name = name
        self.platforms = platforms
        self.rating = rating
        self.description = description
        self.image = image
        self.minSalary = minSalary
        self.maxSalary = maxSalary
    }
}

// MARK: - Mocks

extension ProgrammingLanguage {
    static let mocks: [ProgrammingLanguage] = [
        ProgrammingLanguage(
            name: "Swift",
            platforms: [.mobile, .desktop],
            rating: 4.7,
            description: "Apple's language for iOS, macOS, watchOS and tvOS apps.",
            image: "swift",
            minSalary: 80_000,
            maxSalary: 140_000
        ),
        ProgrammingLanguage(
            name: "JavaScript",
            platforms: [.web, .backend, .mobile, .desktop],
            rating: 4.5,
            description: "The language of the web, also used on servers (Node) and hybrid apps.",
            image: "javascript",
            minSalary: 60_000,
            maxSalary: 120_000
        ),
        ProgrammingLanguage(
            name: "C#",
            platforms: [.desktop, .backend, .mobile],
            rating: 4.4,
            description: "Microsoft's language for Windows apps, services and games (Unity).",
            image: "csharp",
            minSalary: 65_000,
            maxSalary: 125_000
        ),
        ProgrammingLanguage(
            name: "Kotlin",
            platforms: [.mobile, .backend, .desktop],
            rating: 4.6,
            description: "Official language for Android, also runs on the JVM.",
            image: "kotlin",
            minSalary: 70_000,
            maxSalary: 130_000
        ),
        ProgrammingLanguage(
            name: "Python",
            platforms: [.dataAI, .backend, .web],
            rating: 4.8,
            description: "Widely used for data science, AI and automation.",
            image: "python",
            minSalary: 65_000,
            maxSalary: 135_000
        ),
        ProgrammingLanguage(
            name: "Rust",
            platforms: [.systems, .desktop, .backend],
            rating: 4.5,
            description: "Fast and memory-safe, ideal for systems and tooling.",
            image: "rust",
            minSalary: 85_000,
            maxSalary: 150_000
        )
    ]
}
