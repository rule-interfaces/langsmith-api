public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnotationQueues: AnnotationQueues.Interface, Sendable {
        public protocol Interface {
            var populate: LangSmithContracts2.V1.AnnotationQueues.Populate { get }
            var runs: LangSmithContracts2.V1.AnnotationQueues.Runs { get }
            var run: LangSmithContracts2.V1.AnnotationQueues.Run { get }
            var queues: LangSmithContracts2.V1.AnnotationQueues.Queues { get }
            var totalSize: LangSmithContracts2.V1.AnnotationQueues.TotalSize { get }
            var totalArchived: LangSmithContracts2.V1.AnnotationQueues.TotalArchived { get }
            var size: LangSmithContracts2.V1.AnnotationQueues.Size { get }
            var status: LangSmithContracts2.V1.AnnotationQueues.Status { get }
            func list(_ query: LangSmithContracts2.V1.AnnotationQueues.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.AnnotationQueueWithSize]
            func create(_ request: LangSmithContracts2.V1.AnnotationQueues.Request.Create) async throws(LangSmith.Failure) -> LangSmith.AnnotationQueue
            func delete(_ query: LangSmithContracts2.V1.AnnotationQueues.Request.DeleteQuery) async throws(LangSmith.Failure) -> JSON
            func get(queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.AnnotationQueueWithRubric
            func update(queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.AnnotationQueues.Request.Update) async throws(LangSmith.Failure) -> JSON
            func delete(queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
            func export(queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.AnnotationQueues.Request.Export) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/annotation-queues"
        HTTP.Query.form(LangSmithContracts2.V1.AnnotationQueues.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/annotation-queues"
        HTTP.Body.json(LangSmithContracts2.V1.AnnotationQueues.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/annotation-queues"
        HTTP.Query.form(LangSmithContracts2.V1.AnnotationQueues.Request.DeleteQuery.self).minimum(1, "queue_ids") { $0.queueIds.count }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.AnnotationQueues.Request.Update.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.DeleteQueueId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Export: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v1/annotation-queues/status/{}")
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "export"
        HTTP.Body.json(LangSmithContracts2.V1.AnnotationQueues.Request.Export.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues {
    public enum Request {}
}

extension LangSmithContracts2.V1.AnnotationQueues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var name: String?
        public var nameContains: String?
        public var offset: Int64?
        public var limit: Int64?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var queueType: LangSmithContracts2.V1.AnnotationQueues.Request.ListQuery.QueueType?
        public var assignedToMe: Bool?
        public var sortBy: String?
        public var sortByDesc: Bool?
        public var includeRubricKeys: Bool?

        public init(
            ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            name: String? = nil,
            nameContains: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            queueType: LangSmithContracts2.V1.AnnotationQueues.Request.ListQuery.QueueType? = nil,
            assignedToMe: Bool? = nil,
            sortBy: String? = nil,
            sortByDesc: Bool? = nil,
            includeRubricKeys: Bool? = nil
        ) {
            self.ids = ids
            self.name = name
            self.nameContains = nameContains
            self.offset = offset
            self.limit = limit
            self.tagValueId = tagValueId
            self.datasetId = datasetId
            self.queueType = queueType
            self.assignedToMe = assignedToMe
            self.sortBy = sortBy
            self.sortByDesc = sortByDesc
            self.includeRubricKeys = includeRubricKeys
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var numReviewersPerItem: Int64?
        public var enableReservations: Bool?
        public var reservationMinutes: Int64?
        public var reviewerAccessMode: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var defaultDataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var rubricItems: [LangSmith.AnnotationQueueRubricItem]?
        public var rubricInstructions: String?
        public var sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var metadata: JSON?

        public init(
            name: String,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            numReviewersPerItem: Int64? = nil,
            enableReservations: Bool? = nil,
            reservationMinutes: Int64? = nil,
            reviewerAccessMode: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultDataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            rubricItems: [LangSmith.AnnotationQueueRubricItem]? = nil,
            rubricInstructions: String? = nil,
            sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            metadata: JSON? = nil
        ) {
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.numReviewersPerItem = numReviewersPerItem
            self.enableReservations = enableReservations
            self.reservationMinutes = reservationMinutes
            self.reviewerAccessMode = reviewerAccessMode
            self.id = id
            self.defaultDataset = defaultDataset
            self.rubricItems = rubricItems
            self.rubricInstructions = rubricInstructions
            self.sessionIds = sessionIds
            self.metadata = metadata
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var queueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(queueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.queueIds = queueIds
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var defaultDataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var numReviewersPerItem: Int64?
        public var enableReservations: Bool?
        public var reservationMinutes: Int64?
        public var rubricItems: [LangSmith.AnnotationQueueRubricItem]?
        public var rubricInstructions: String?
        public var metadata: JSON?
        public var reviewerAccessMode: LangSmithContracts2.V1.AnnotationQueues.Request.Update.ReviewerAccessMode?

        public init(
            name: String? = nil,
            description: String? = nil,
            defaultDataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            numReviewersPerItem: Int64? = nil,
            enableReservations: Bool? = nil,
            reservationMinutes: Int64? = nil,
            rubricItems: [LangSmith.AnnotationQueueRubricItem]? = nil,
            rubricInstructions: String? = nil,
            metadata: JSON? = nil,
            reviewerAccessMode: LangSmithContracts2.V1.AnnotationQueues.Request.Update.ReviewerAccessMode? = nil
        ) {
            self.name = name
            self.description = description
            self.defaultDataset = defaultDataset
            self.numReviewersPerItem = numReviewersPerItem
            self.enableReservations = enableReservations
            self.reservationMinutes = reservationMinutes
            self.rubricItems = rubricItems
            self.rubricInstructions = rubricInstructions
            self.metadata = metadata
            self.reviewerAccessMode = reviewerAccessMode
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includeAnnotatorDetail: Bool?

        public init(startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, includeAnnotatorDetail: Bool? = nil) {
            self.startTime = startTime
            self.endTime = endTime
            self.includeAnnotatorDetail = includeAnnotatorDetail
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Request.ListQuery.QueueType {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.AnnotationQueues.Request.ListQuery {
    public enum QueueType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case single
        case pairwise
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Request.Update.ReviewerAccessMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "assigned": .assigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .assigned: "assigned"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Request.Update {
    public enum ReviewerAccessMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case assigned
        case other(String)
    }
}
