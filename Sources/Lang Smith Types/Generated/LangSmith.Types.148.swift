public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAnnotationQueueListItem: Hashable, Sendable, JSON.Coded {
        public var addedAt: String?
        public var agreementState: LangSmith.AnnotationqueuesAnnotationQueueListItem.AgreementState?
        public var assignedTo: [String]?
        public var completedBy: [String]?
        public var effectiveAddedAt: String?
        public var hasUnresolvedKeys: Bool?
        public var id: String?
        public var itemType: LangSmith.AnnotationqueuesAnnotationQueueListItem.ItemType?
        public var keyAgreements: [String: LangSmith.AnnotationqueuesItemKeyAgreement]?
        public var lastReviewedTime: String?
        public var projectId: String?
        public var queueId: String?
        public var reservedBy: [String]?
        public var runId: String?
        public var sourceProposedExampleId: String?
        public var sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceType: LangSmith.AnnotationqueuesAnnotationQueueListItem.SourceType?
        public var startTime: String?
        public var threadId: String?

        public init(
            addedAt: String? = nil,
            agreementState: LangSmith.AnnotationqueuesAnnotationQueueListItem.AgreementState? = nil,
            assignedTo: [String]? = nil,
            completedBy: [String]? = nil,
            effectiveAddedAt: String? = nil,
            hasUnresolvedKeys: Bool? = nil,
            id: String? = nil,
            itemType: LangSmith.AnnotationqueuesAnnotationQueueListItem.ItemType? = nil,
            keyAgreements: [String: LangSmith.AnnotationqueuesItemKeyAgreement]? = nil,
            lastReviewedTime: String? = nil,
            projectId: String? = nil,
            queueId: String? = nil,
            reservedBy: [String]? = nil,
            runId: String? = nil,
            sourceProposedExampleId: String? = nil,
            sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceType: LangSmith.AnnotationqueuesAnnotationQueueListItem.SourceType? = nil,
            startTime: String? = nil,
            threadId: String? = nil
        ) {
            self.addedAt = addedAt
            self.agreementState = agreementState
            self.assignedTo = assignedTo
            self.completedBy = completedBy
            self.effectiveAddedAt = effectiveAddedAt
            self.hasUnresolvedKeys = hasUnresolvedKeys
            self.id = id
            self.itemType = itemType
            self.keyAgreements = keyAgreements
            self.lastReviewedTime = lastReviewedTime
            self.projectId = projectId
            self.queueId = queueId
            self.reservedBy = reservedBy
            self.runId = runId
            self.sourceProposedExampleId = sourceProposedExampleId
            self.sourceRuleId = sourceRuleId
            self.sourceType = sourceType
            self.startTime = startTime
            self.threadId = threadId
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueListItem.AgreementState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agreed": .agreed
            case "disagreed": .disagreed
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agreed: "agreed"
        case .disagreed: "disagreed"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueListItem.ItemType {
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

extension LangSmith.AnnotationqueuesAnnotationQueueListItem.SourceType {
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

extension LangSmith.AnnotationqueuesAnnotationQueueListItem {
    public enum AgreementState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agreed
        case disagreed
        case none
        case other(String)
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueListItem {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case run
        case thread
        case other(String)
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueListItem {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rule
        case ui
        case api
        case bulkAdd
        case flagIssue
        case other(String)
    }
}
