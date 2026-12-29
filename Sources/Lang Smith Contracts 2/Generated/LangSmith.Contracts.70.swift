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
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts2.V1.AnnotationQueues.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.AnnotationQueues.Runs.Delete.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Delete: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs/delete"
        HTTP.Body.json(LangSmithContracts2.V1.AnnotationQueues.Runs.Delete.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Delete {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var deleteAll: Bool?
        public var runIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludeRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(deleteAll: Bool? = nil, runIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, excludeRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.deleteAll = deleteAll
            self.runIds = runIds
            self.excludeRunIds = excludeRunIds
        }
    }
}
