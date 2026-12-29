public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts3.V1.Mcp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Proxy: Proxy.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts3.V1.Mcp.Proxy.RequestValues.GetQuery) async throws(LangSmith.Failure) -> JSON
            func callAsFunction(_ request: LangSmithContracts3.V1.Mcp.Proxy.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Mcp.Proxy: HTTP.Interface {}

extension LangSmithContracts3.V1.Mcp.Proxy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/mcp/proxy"
        HTTP.Query.form(LangSmithContracts3.V1.Mcp.Proxy.RequestValues.GetQuery.self)
    }
}

extension LangSmithContracts3.V1.Mcp.Proxy.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/mcp/proxy"
        HTTP.Body.json(LangSmithContracts3.V1.Mcp.Proxy.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.Mcp.Proxy {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.Mcp.Proxy.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var url: String
        public var acceptStream: Bool?
        public var timeout: Int64?

        public init(url: String, acceptStream: Bool? = nil, timeout: Int64? = nil) {
            self.url = url
            self.acceptStream = acceptStream
            self.timeout = timeout
        }
    }
}

extension LangSmithContracts3.V1.Mcp.Proxy.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var method: LangSmithContracts3.V1.Mcp.Proxy.RequestValues.CallAsFunction.Method?
        public var headers: [String: String]?
        public var timeout: Int64?
        public var body: JSON?
        public var oauthProviderId: String?
        public var lsUserId: String?
        public var agentId: String?

        public init(
            url: String,
            method: LangSmithContracts3.V1.Mcp.Proxy.RequestValues.CallAsFunction.Method? = nil,
            headers: [String: String]? = nil,
            timeout: Int64? = nil,
            body: JSON? = nil,
            oauthProviderId: String? = nil,
            lsUserId: String? = nil,
            agentId: String? = nil
        ) {
            self.url = url
            self.method = method
            self.headers = headers
            self.timeout = timeout
            self.body = body
            self.oauthProviderId = oauthProviderId
            self.lsUserId = lsUserId
            self.agentId = agentId
        }
    }
}

extension LangSmithContracts3.V1.Mcp.Proxy.RequestValues.CallAsFunction.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "PATCH": .patch
            case "HEAD": .head
            case "OPTIONS": .options
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.Mcp.Proxy.RequestValues.CallAsFunction {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case head
        case options
        case other(String)
    }
}
