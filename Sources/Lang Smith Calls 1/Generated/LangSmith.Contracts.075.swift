public import Async_Sequence
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func stream(
                _ query: LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunctionQuery,
                _ request: LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> Async.Sequence.Witness<LangSmith.SharedSSEEvent, LangSmith.Failure>
            func callAsFunction(
                _ query: LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunctionQuery,
                _ request: LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.SqlqueryQueryResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sql.Query: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sql.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sql/query"
        HTTP.Query.form(LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Sql.Query.Stream: HTTP.Streaming {
    public typealias Part = LangSmith.SharedSSEEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sql/query"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunction.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.named) }
}

extension LangSmithContracts.API.V2.Sql.Query {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sql.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var schemaOnly: Bool?

        public init(schemaOnly: Bool? = nil) {
            self.schemaOnly = schemaOnly
        }
    }
}

extension LangSmithContracts.API.V2.Sql.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var query: String

        public init(projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], query: String) {
            self.projectIds = projectIds
            self.query = query
        }
    }
}
