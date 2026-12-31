public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAnnotationQueueItem: Hashable, Sendable, JSON.Coded {
        public var addedAt: String?
        public var id: String?
        public var itemType: LangSmith.AnnotationqueuesAnnotationQueueItem.ItemType?
        public var lastReviewedTime: String?
        public var projectId: String?
        public var queueId: String?
        public var runId: String?
        public var sourceProposedExampleId: String?
        public var sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceType: LangSmith.AnnotationqueuesAnnotationQueueItem.SourceType?
        public var startTime: String?
        public var threadId: String?

        public init(
            addedAt: String? = nil,
            id: String? = nil,
            itemType: LangSmith.AnnotationqueuesAnnotationQueueItem.ItemType? = nil,
            lastReviewedTime: String? = nil,
            projectId: String? = nil,
            queueId: String? = nil,
            runId: String? = nil,
            sourceProposedExampleId: String? = nil,
            sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceType: LangSmith.AnnotationqueuesAnnotationQueueItem.SourceType? = nil,
            startTime: String? = nil,
            threadId: String? = nil
        ) {
            self.addedAt = addedAt
            self.id = id
            self.itemType = itemType
            self.lastReviewedTime = lastReviewedTime
            self.projectId = projectId
            self.queueId = queueId
            self.runId = runId
            self.sourceProposedExampleId = sourceProposedExampleId
            self.sourceRuleId = sourceRuleId
            self.sourceType = sourceType
            self.startTime = startTime
            self.threadId = threadId
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItem.ItemType {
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

extension LangSmith.AnnotationqueuesAnnotationQueueItem.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RULE": .rule
            case "UI": .ui
            case "API": .api
            case "BULK_ADD": .bulkAdd
            case "FLAG_ISSUE": .flagIssue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rule: "RULE"
        case .ui: "UI"
        case .api: "API"
        case .bulkAdd: "BULK_ADD"
        case .flagIssue: "FLAG_ISSUE"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItem {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case run
        case thread
        case other(String)
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItem {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rule
        case ui
        case api
        case bulkAdd
        case flagIssue
        case other(String)
    }
}
