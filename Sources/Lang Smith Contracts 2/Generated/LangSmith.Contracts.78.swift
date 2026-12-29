public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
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

extension LangSmithContracts2.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func create(annotationQueueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.AnnotationQueues.Status.Request.Create) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Status: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.Status.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/annotation-queues/status"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.AnnotationQueues.Status.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Status {
    public enum Request {}
}

extension LangSmithContracts2.V1.AnnotationQueues.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var overrideAddedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: String? = nil, overrideAddedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.overrideAddedAt = overrideAddedAt
        }
    }
}
