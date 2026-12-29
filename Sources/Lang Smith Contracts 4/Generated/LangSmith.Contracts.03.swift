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
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                queueId: String,
                _ request: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/annotation-queues"
        \.queueId
        "items/delete"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete {
    public enum RequestValues {}
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var itemIds: [String]?
        public var runIds: [String]?

        public init(itemIds: [String]? = nil, runIds: [String]? = nil) {
            self.itemIds = itemIds
            self.runIds = runIds
        }
    }
}
