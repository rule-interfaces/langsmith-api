public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationQueueWithRubric: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var queueType: LangSmith.AnnotationQueueWithRubric.QueueType
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var numReviewersPerItem: Int64?
        public var enableReservations: Bool?
        public var reservationMinutes: Int64?
        public var reviewerAccessMode: String?
        public var sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var defaultDataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var assignedReviewers: [LangSmith.AssignedReviewer]?
        public var rubricItems: [LangSmith.AnnotationQueueRubricItem]?
        public var rubricInstructions: String?

        public init(
            name: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            queueType: LangSmith.AnnotationQueueWithRubric.QueueType,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            numReviewersPerItem: Int64? = nil,
            enableReservations: Bool? = nil,
            reservationMinutes: Int64? = nil,
            reviewerAccessMode: String? = nil,
            sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultDataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            assignedReviewers: [LangSmith.AssignedReviewer]? = nil,
            rubricItems: [LangSmith.AnnotationQueueRubricItem]? = nil,
            rubricInstructions: String? = nil
        ) {
            self.name = name
            self.id = id
            self.tenantId = tenantId
            self.queueType = queueType
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.numReviewersPerItem = numReviewersPerItem
            self.enableReservations = enableReservations
            self.reservationMinutes = reservationMinutes
            self.reviewerAccessMode = reviewerAccessMode
            self.sourceRuleId = sourceRuleId
            self.runRuleId = runRuleId
            self.defaultDataset = defaultDataset
            self.metadata = metadata
            self.assignedReviewers = assignedReviewers
            self.rubricItems = rubricItems
            self.rubricInstructions = rubricInstructions
        }
    }
}

extension LangSmith.AnnotationQueueWithRubric.QueueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "single": .single
            case "pairwise": .pairwise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .single: "single"
        case .pairwise: "pairwise"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationQueueWithRubric {
    public enum QueueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case single
        case pairwise
        case other(String)
    }
}
