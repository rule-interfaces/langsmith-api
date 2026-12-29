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
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Public.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.Public.Runs.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.ListPublicRunsResponse
        }
    }
}

extension LangSmithContracts2.V1.Public.Runs.Query: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Runs.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs/query"
        HTTP.Body.json(LangSmithContracts2.V1.Public.Runs.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Public.Runs.Query {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Public.Runs.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.id = id
        }
    }
}
