public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reviews: Reviews.Interface, Sendable {
        public protocol Interface {
            func get(queueId: String, itemId: String) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemReviews
            func replace(
                queueId: String,
                itemId: String,
                key: String,
                _ request: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Request.Replace
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemKeyReviews
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/annotation-queues"
        \.queueId
        "items"
        \.itemId
        "reviews"
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/platform/annotation-queues"
        \.queueId
        "items"
        \.itemId
        "reviews"
        \.key
        HTTP.Body.json(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Request.Replace.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var score: Double?
        public var value: String?
        public var values: [String]?

        public init(score: Double? = nil, value: String? = nil, values: [String]? = nil) {
            self.score = score
            self.value = value
            self.values = values
        }
    }
}
