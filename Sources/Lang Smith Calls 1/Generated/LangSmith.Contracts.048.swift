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

extension LangSmithContracts.API.V2.Sandboxes.Commands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Output: Output.Interface, Sendable {
        public protocol Interface {
            func get(
                sandboxId: String,
                commandId: String,
                _ query: LangSmithContracts.API.V2.Sandboxes.Commands.Output.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxapiCommandHistoryOutputResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Output: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Output.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes"
        \.sandboxId
        "commands"
        \.commandId
        "output"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Commands.Output.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Output {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Output.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var maxBytesPerStream: Int64?
        public var maxEventsPerStream: Int64?

        public init(cursor: String? = nil, maxBytesPerStream: Int64? = nil, maxEventsPerStream: Int64? = nil) {
            self.cursor = cursor
            self.maxBytesPerStream = maxBytesPerStream
            self.maxEventsPerStream = maxEventsPerStream
        }
    }
}
