public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.AiSearch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parse: Parse.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts.API.V2.AiSearch.Parse.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.QueryAISearchParseResponse
        }
    }
}

extension LangSmithContracts.API.V2.AiSearch.Parse: HTTP.Interface {}

extension LangSmithContracts.API.V2.AiSearch.Parse.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ai-search/parse"
        HTTP.Body.json(LangSmithContracts.API.V2.AiSearch.Parse.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.AiSearch.Parse {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.AiSearch.Parse.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aiSearch: String
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var allowClarification: Bool?
        public var scope: LangSmithContracts.API.V2.AiSearch.Parse.RequestValues.CallAsFunction.Scope?

        public init(
            aiSearch: String,
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            allowClarification: Bool? = nil,
            scope: LangSmithContracts.API.V2.AiSearch.Parse.RequestValues.CallAsFunction.Scope? = nil
        ) {
            self.aiSearch = aiSearch
            self.projectIds = projectIds
            self.allowClarification = allowClarification
            self.scope = scope
        }
    }
}

extension LangSmithContracts.API.V2.AiSearch.Parse.RequestValues.CallAsFunction.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "runs": .runs
            case "traces": .traces
            case "threads": .threads
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runs: "runs"
        case .traces: "traces"
        case .threads: "threads"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.AiSearch.Parse.RequestValues.CallAsFunction {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runs
        case traces
        case threads
        case other(String)
    }
}
