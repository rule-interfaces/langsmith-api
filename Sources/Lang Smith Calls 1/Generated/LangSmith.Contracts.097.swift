public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts.API.Repos.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: String,
                repo: String,
                tagName: String,
                _ query: LangSmithContracts.API.Repos.Tags.History.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.TagTransitionsTagTransitionHistoryResponse
        }
    }
}

extension LangSmithContracts.API.Repos.Tags.History: HTTP.Interface {}

extension LangSmithContracts.API.Repos.Tags.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "tags"
        \.tagName
        "history"
        HTTP.Query.form(LangSmithContracts.API.Repos.Tags.History.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.Repos.Tags.History {
    public enum Request {}
}

extension LangSmithContracts.API.Repos.Tags.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}
