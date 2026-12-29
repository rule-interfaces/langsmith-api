public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.AnnotationQueues.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByKey: ByKey.Interface, Sendable {
        public protocol Interface {
            func create(
                queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey.Request.CreateQuery,
                _ request: [LangSmith.AddRunToQueueByKeyRequest]
            ) async throws(LangSmith.Failure) -> [LangSmith.AnnotationQueueRun]
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs/by-key"
        HTTP.Query.form(LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey.Request.CreateQuery.self)
        HTTP.Body.json([LangSmith.AddRunToQueueByKeyRequest].self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey {
    public enum Request {}
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var extendTraceRetention: Bool?

        public init(extendTraceRetention: Bool? = nil) {
            self.extendTraceRetention = extendTraceRetention
        }
    }
}
