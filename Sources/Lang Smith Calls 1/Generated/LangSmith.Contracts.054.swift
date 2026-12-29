public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stdin: Stdin.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                sandboxId: String,
                _ query: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.RequestValues.CallAsFunctionQuery,
                _ request: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxesExecStreamStdinResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "execute/stream/stdin"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var commandId: String?
        public var close: Bool?

        public init(commandId: String? = nil, close: Bool? = nil) {
            self.commandId = commandId
            self.close = close
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var close: Bool?
        public var commandId: String?
        public var data: IETF.RFC.`4648`.Base64.Bytes?

        public init(close: Bool? = nil, commandId: String? = nil, data: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.close = close
            self.commandId = commandId
            self.data = data
        }
    }
}
