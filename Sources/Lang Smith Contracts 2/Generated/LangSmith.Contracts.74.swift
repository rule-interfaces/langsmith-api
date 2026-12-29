public import Coder
import Form_IETF_RFC_4122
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
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queues: Queues.Interface, Sendable {
        public protocol Interface {
            func list(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> [LangSmith.AnnotationQueue]
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Queues: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.Queues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "queues"
    }
}
