// GitHubScore

import Foundation

let username = "badchoice"

guard let url = URL(string: "https://api.github.com/users/\(username)/events") else {
    fatalError("URL invàlida")
}

struct GitHubEvent: Decodable {
    let id: String
    let type: String
}

let pointsByType: [String: Int] = [
    "PushEvent": 5,
    "CreateEvent": 4,
    "IssuesEvent": 3,
    "CommitCommentEvent": 2
]

func score(for events: [GitHubEvent]) -> Int {
    events
        .map { pointsByType[$0.type, default: 1] }
        .reduce(0, +)
}

var request = URLRequest(url: url)
request.setValue("revo-prova-tecnica", forHTTPHeaderField: "User-Agent")

do {
    let (data, _) = try await URLSession.shared.data(for: request)

    let events = try JSONDecoder().decode([GitHubEvent].self, from: data)

    print("------------------------GitHubScore--------------------------")
    print("GitHub Score:", score(for: events))
    print("--------------------------------------------------------------")
} catch {
    print("Error:", error)
}



