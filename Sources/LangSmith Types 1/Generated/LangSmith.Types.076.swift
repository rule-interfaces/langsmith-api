public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAnnotationQueueItemPlacementResponse: Hashable, Sendable, JSON.Coded {
        public var agreementCursor: String?
        public var cursor: String?
        public var hasUnresolvedKeys: Bool?
        public var itemType: LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse.ItemType?
        public var position: Int64?
        public var section: LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse.Section?
        public var waitingOnOthersCursor: String?

        public init(
            agreementCursor: String? = nil,
            cursor: String? = nil,
            hasUnresolvedKeys: Bool? = nil,
            itemType: LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse.ItemType? = nil,
            position: Int64? = nil,
            section: LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse.Section? = nil,
            waitingOnOthersCursor: String? = nil
        ) {
            self.agreementCursor = agreementCursor
            self.cursor = cursor
            self.hasUnresolvedKeys = hasUnresolvedKeys
            self.itemType = itemType
            self.position = position
            self.section = section
            self.waitingOnOthersCursor = waitingOnOthersCursor
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUN": .run
            case "THREAD": .thread
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .run: "RUN"
        case .thread: "THREAD"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse.Section {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "needs_my_review": .needsMyReview
            case "needs_others_review": .needsOthersReview
            case "waiting_on_others": .waitingOnOthers
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .needsMyReview: "needs_my_review"
        case .needsOthersReview: "needs_others_review"
        case .waitingOnOthers: "waiting_on_others"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case run
        case thread
        case other(String)
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse {
    public enum Section: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case needsMyReview
        case needsOthersReview
        case waitingOnOthers
        case archived
        case other(String)
    }
}
