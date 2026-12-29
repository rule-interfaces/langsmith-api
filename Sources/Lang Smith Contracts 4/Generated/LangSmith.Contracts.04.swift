public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Finals: Finals.Interface, Sendable {
        public protocol Interface {
            func replace(
                queueId: String,
                itemId: String,
                key: String,
                _ request: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Request.Replace
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemKeyAgreement
            func delete(queueId: String, itemId: String, key: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/platform/annotation-queues"
        \.queueId
        "items"
        \.itemId
        "finals"
        \.key
        HTTP.Body.json(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Request.Replace.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/annotation-queues"
        \.queueId
        "items"
        \.itemId
        "finals"
        \.key
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Request {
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
