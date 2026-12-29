public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Placement: Placement.Interface, Sendable {
        public protocol Interface {
            func get(queueId: String, itemId: String) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Placement: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Placement.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/annotation-queues"
        \.queueId
        "items"
        \.itemId
        "placement"
    }
}
