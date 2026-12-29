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
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TotalArchived: TotalArchived.Interface, Sendable {
        public protocol Interface {
            func get(
                queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.AnnotationQueues.TotalArchived.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationQueueSize
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.TotalArchived: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.TotalArchived.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "total_archived"
        HTTP.Query.form(LangSmithContracts2.V1.AnnotationQueues.TotalArchived.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.TotalArchived {
    public enum Request {}
}

extension LangSmithContracts2.V1.AnnotationQueues.TotalArchived.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
