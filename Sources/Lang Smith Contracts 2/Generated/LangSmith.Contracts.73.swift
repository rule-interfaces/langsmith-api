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
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func get(
                queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                index: Int64,
                _ query: LangSmithContracts2.V1.AnnotationQueues.Run.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.RunWithAnnotationQueueInfo
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Run: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.Run.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "run"
        \.index
        HTTP.Query.form(LangSmithContracts2.V1.AnnotationQueues.Run.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Run {
    public enum Request {}
}

extension LangSmithContracts2.V1.AnnotationQueues.Run.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeExtra: Bool?

        public init(includeExtra: Bool? = nil) {
            self.includeExtra = includeExtra
        }
    }
}
