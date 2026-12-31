public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesCreateAnnotationQueueItemStatusResponse: Hashable, Sendable, JSON.Coded {
        public var isArchived: Bool?
        public var overrideAddedAt: String?
        public var queueItemId: String?
        public var status: LangSmith.AnnotationqueuesCreateAnnotationQueueItemStatusResponse.Status?

        public init(isArchived: Bool? = nil, overrideAddedAt: String? = nil, queueItemId: String? = nil, status: LangSmith.AnnotationqueuesCreateAnnotationQueueItemStatusResponse.Status? = nil) {
            self.isArchived = isArchived
            self.overrideAddedAt = overrideAddedAt
            self.queueItemId = queueItemId
            self.status = status
        }
    }
}

extension LangSmith.AnnotationqueuesCreateAnnotationQueueItemStatusResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "viewed": .viewed
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .viewed: "viewed"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationqueuesCreateAnnotationQueueItemStatusResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case viewed
        case completed
        case other(String)
    }
}
