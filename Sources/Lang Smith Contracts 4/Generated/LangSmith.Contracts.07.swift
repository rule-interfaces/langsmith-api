public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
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
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var count: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count { get }
            var delete: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete { get }
            var finals: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals { get }
            var placement: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Placement { get }
            var reviews: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews { get }
            func status(
                queueItemId: String,
                _ request: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Status
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesCreateAnnotationQueueItemStatusResponse
            func list(
                queueId: String,
                _ query: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesListAnnotationQueueItemsResponse
            func create(
                queueId: String,
                _ query: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.CreateQuery,
                _ request: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAddAnnotationQueueItemsResponse
            func update(
                queueId: String,
                itemId: String,
                _ request: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItem
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Status: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/annotation-queues/items"
        \.queueItemId
        "status"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Status.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/annotation-queues"
        \.queueId
        "items"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/annotation-queues"
        \.queueId
        "items"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.CreateQuery.self)
        HTTP.Body.json(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/annotation-queues"
        \.queueId
        "items"
        \.itemId
        HTTP.Body.json(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var overrideAddedAt: String?
        public var status: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Status.StatusValue?

        public init(overrideAddedAt: String? = nil, status: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Status.StatusValue? = nil) {
            self.overrideAddedAt = overrideAddedAt
            self.status = status
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.Status
        public var pageSize: Int64?
        public var cursor: String?
        public var itemType: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.ItemType?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var direction: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.Direction?
        public var agreement: String?
        public var hasUnresolvedKeys: Bool?

        public init(
            status: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.Status,
            pageSize: Int64? = nil,
            cursor: String? = nil,
            itemType: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.ItemType? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            direction: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.Direction? = nil,
            agreement: String? = nil,
            hasUnresolvedKeys: Bool? = nil
        ) {
            self.status = status
            self.pageSize = pageSize
            self.cursor = cursor
            self.itemType = itemType
            self.minStartTime = minStartTime
            self.maxStartTime = maxStartTime
            self.sourceRuleId = sourceRuleId
            self.direction = direction
            self.agreement = agreement
            self.hasUnresolvedKeys = hasUnresolvedKeys
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var extendTraceRetention: Bool?

        public init(extendTraceRetention: Bool? = nil) {
            self.extendTraceRetention = extendTraceRetention
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.AnnotationqueuesAnnotationQueueItemInput]?

        public init(items: [LangSmith.AnnotationqueuesAnnotationQueueItemInput]? = nil) {
            self.items = items
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.addedAt = addedAt
            self.lastReviewedTime = lastReviewedTime
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Status.StatusValue {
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

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Status {
    public enum StatusValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case viewed
        case completed
        case other(String)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.ItemType {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case waitingOnOthers = "waiting_on_others"
        case needsMyReview = "needs_my_review"
        case needsOthersReview = "needs_others_review"
        case archived
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case run = "RUN"
        case thread = "THREAD"
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case forward
        case backward
    }
}
