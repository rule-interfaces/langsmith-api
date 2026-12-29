public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Ace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Execute: Execute.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts2.V1.Ace.Execute.Request.Create) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Ace.Execute: HTTP.Interface {}

extension LangSmithContracts2.V1.Ace.Execute.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/ace/execute"
        HTTP.Body.json(LangSmithContracts2.V1.Ace.Execute.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Ace.Execute {
    public enum Request {}
}

extension LangSmithContracts2.V1.Ace.Execute.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var args: [JSON]
        public var code: String
        public var language: String

        public init(args: [JSON], code: String, language: String) {
            self.args = args
            self.code = code
            self.language = language
        }
    }
}
