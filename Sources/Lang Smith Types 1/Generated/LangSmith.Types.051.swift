public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptWebhookPayload: Hashable, Sendable, JSON.Coded {
        public var promptId: String
        public var promptName: String
        public var manifest: JSON
        public var commitHash: String
        public var createdAt: String
        public var createdBy: String
        public var event: LangSmith.PromptWebhookPayload.Event
        public var tagName: String?

        public init(
            promptId: String,
            promptName: String,
            manifest: JSON,
            commitHash: String,
            createdAt: String,
            createdBy: String,
            event: LangSmith.PromptWebhookPayload.Event,
            tagName: String? = nil
        ) {
            self.promptId = promptId
            self.promptName = promptName
            self.manifest = manifest
            self.commitHash = commitHash
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.event = event
            self.tagName = tagName
        }
    }
}

extension LangSmith.PromptWebhookPayload.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commit": .commit
            case "tag:create": .tagCreate
            case "tag:update": .tagUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commit: "commit"
        case .tagCreate: "tag:create"
        case .tagUpdate: "tag:update"
        case .other(let value): value
        }
    }
}

extension LangSmith.PromptWebhookPayload {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commit
        case tagCreate
        case tagUpdate
        case other(String)
    }
}
