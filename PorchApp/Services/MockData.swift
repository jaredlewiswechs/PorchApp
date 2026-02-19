import Foundation

enum MockData {
    static let currentUser = User(
        id: UUID(uuidString: "00000000-0000-0000-0000-000000000001")!,
        displayName: "Alex Rivera",
        username: "alex",
        bio: "Coffee enthusiast. Dog parent. Building things.",
        joinedAt: Date(timeIntervalSince1970: 1_700_000_000),
        mood: .chill
    )

    static let friends: [User] = [
        User(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000002")!,
            displayName: "Jordan Kim",
            username: "jordan",
            bio: "Sunset chaser and bookworm",
            joinedAt: Date(timeIntervalSince1970: 1_700_100_000),
            mood: .happy
        ),
        User(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000003")!,
            displayName: "Sam Chen",
            username: "samchen",
            bio: "Cooking my way through every cuisine",
            joinedAt: Date(timeIntervalSince1970: 1_700_200_000),
            mood: .creative
        ),
        User(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000004")!,
            displayName: "Taylor Brooks",
            username: "tbrooks",
            bio: "Trail runner & plant collector",
            joinedAt: Date(timeIntervalSince1970: 1_700_300_000),
            mood: .adventurous
        ),
        User(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000005")!,
            displayName: "Morgan Lee",
            username: "morganlee",
            bio: "Guitarist. Cat person. Night owl.",
            joinedAt: Date(timeIntervalSince1970: 1_700_400_000),
            mood: .cozy
        ),
        User(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000006")!,
            displayName: "Casey Park",
            username: "caseyp",
            bio: "Photography & good vibes only",
            joinedAt: Date(timeIntervalSince1970: 1_700_500_000),
            mood: .grateful
        ),
    ]

    static let posts: [Post] = {
        let jordan = friends[0]
        let sam = friends[1]
        let taylor = friends[2]
        let morgan = friends[3]
        let casey = friends[4]

        return [
            Post(
                id: UUID(uuidString: "10000000-0000-0000-0000-000000000001")!,
                authorID: jordan.id,
                content: "Just finished reading the most incredible book. Sometimes you find a story that changes how you see everything. Feeling grateful for quiet Sunday mornings.",
                postType: .text,
                reactions: [
                    Reaction(id: UUID(), userID: currentUser.id, type: .heart, createdAt: .now),
                    Reaction(id: UUID(), userID: sam.id, type: .support, createdAt: .now),
                ],
                comments: [
                    Comment(id: UUID(), authorID: currentUser.id, content: "What book? I need a good read!", createdAt: .now),
                ],
                createdAt: Date(timeIntervalSinceNow: -3_600)
            ),
            Post(
                id: UUID(uuidString: "10000000-0000-0000-0000-000000000002")!,
                authorID: sam.id,
                content: "Made homemade pasta from scratch for the first time! It's not perfect but it's mine and it tastes like victory",
                postType: .status,
                reactions: [
                    Reaction(id: UUID(), userID: currentUser.id, type: .celebrate, createdAt: .now),
                    Reaction(id: UUID(), userID: taylor.id, type: .heart, createdAt: .now),
                    Reaction(id: UUID(), userID: morgan.id, type: .laugh, createdAt: .now),
                ],
                comments: [],
                createdAt: Date(timeIntervalSinceNow: -7_200)
            ),
            Post(
                id: UUID(uuidString: "10000000-0000-0000-0000-000000000003")!,
                authorID: currentUser.id,
                content: "Golden hour on the porch tonight was something else. Sometimes you just need to sit and watch the world slow down.",
                postType: .text,
                reactions: [
                    Reaction(id: UUID(), userID: jordan.id, type: .heart, createdAt: .now),
                    Reaction(id: UUID(), userID: sam.id, type: .wave, createdAt: .now),
                ],
                comments: [],
                createdAt: Date(timeIntervalSinceNow: -14_400)
            ),
            Post(
                id: UUID(uuidString: "10000000-0000-0000-0000-000000000004")!,
                authorID: taylor.id,
                content: "Hit a personal best on my trail run today! The mountain doesn't care about your excuses, and that's what I love about it.",
                postType: .status,
                reactions: [
                    Reaction(id: UUID(), userID: currentUser.id, type: .celebrate, createdAt: .now),
                    Reaction(id: UUID(), userID: casey.id, type: .support, createdAt: .now),
                ],
                comments: [
                    Comment(id: UUID(), authorID: morgan.id, content: "You're an inspiration!", createdAt: .now),
                ],
                createdAt: Date(timeIntervalSinceNow: -28_800)
            ),
            Post(
                id: UUID(uuidString: "10000000-0000-0000-0000-000000000005")!,
                authorID: morgan.id,
                content: "Wrote a new song tonight. There's something magical about 2am and an acoustic guitar. Can't wait to share it with you all.",
                postType: .text,
                reactions: [
                    Reaction(id: UUID(), userID: currentUser.id, type: .heart, createdAt: .now),
                    Reaction(id: UUID(), userID: jordan.id, type: .support, createdAt: .now),
                    Reaction(id: UUID(), userID: sam.id, type: .celebrate, createdAt: .now),
                ],
                comments: [
                    Comment(id: UUID(), authorID: currentUser.id, content: "Can't wait to hear it!", createdAt: .now),
                ],
                createdAt: Date(timeIntervalSinceNow: -43_200)
            ),
            Post(
                id: UUID(uuidString: "10000000-0000-0000-0000-000000000006")!,
                authorID: casey.id,
                content: "Captured the most beautiful sunrise this morning. No filter needed when nature does the work. Feeling incredibly lucky to witness moments like this.",
                postType: .photo,
                reactions: [
                    Reaction(id: UUID(), userID: jordan.id, type: .heart, createdAt: .now),
                    Reaction(id: UUID(), userID: sam.id, type: .wave, createdAt: .now),
                    Reaction(id: UUID(), userID: taylor.id, type: .celebrate, createdAt: .now),
                ],
                comments: [],
                createdAt: Date(timeIntervalSinceNow: -57_600)
            ),
        ]
    }()

    static let friendRequests: [Friendship] = [
        Friendship(
            id: UUID(),
            userID: UUID(uuidString: "00000000-0000-0000-0000-000000000007")!,
            friendID: currentUser.id,
            status: .pending,
            createdAt: Date(timeIntervalSinceNow: -1_800)
        ),
    ]

    static let notifications: [PorchNotification] = [
        PorchNotification(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000001")!,
            recipientID: currentUser.id,
            type: .wave,
            actorID: friends[0].id,
            referenceID: nil,
            isRead: false,
            createdAt: Date(timeIntervalSinceNow: -600)
        ),
        PorchNotification(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000002")!,
            recipientID: currentUser.id,
            type: .reaction,
            actorID: friends[1].id,
            referenceID: posts[2].id,
            isRead: false,
            createdAt: Date(timeIntervalSinceNow: -1_800)
        ),
        PorchNotification(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000003")!,
            recipientID: currentUser.id,
            type: .comment,
            actorID: friends[0].id,
            referenceID: posts[2].id,
            isRead: true,
            createdAt: Date(timeIntervalSinceNow: -3_600)
        ),
        PorchNotification(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000004")!,
            recipientID: currentUser.id,
            type: .friendRequest,
            actorID: UUID(uuidString: "00000000-0000-0000-0000-000000000007")!,
            referenceID: nil,
            isRead: false,
            createdAt: Date(timeIntervalSinceNow: -1_800)
        ),
        PorchNotification(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000005")!,
            recipientID: currentUser.id,
            type: .friendAccepted,
            actorID: friends[3].id,
            referenceID: nil,
            isRead: true,
            createdAt: Date(timeIntervalSinceNow: -86_400)
        ),
    ]

    static func user(for id: UUID) -> User? {
        if id == currentUser.id { return currentUser }
        if let friend = friends.first(where: { $0.id == id }) { return friend }
        if id == UUID(uuidString: "00000000-0000-0000-0000-000000000007")! {
            return User(id: id, displayName: "Riley Quinn", username: "rileyq", bio: "New here!", joinedAt: .now)
        }
        return nil
    }
}
