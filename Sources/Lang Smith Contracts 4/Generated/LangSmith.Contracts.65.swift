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
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tools: Tools.Interface, Sendable {
        public protocol Interface {
            var id: LangSmithContracts4.V1.Platform.Tools.Id { get }
            func list(_ query: LangSmithContracts4.V1.Platform.Tools.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.ToolsListToolsResponse
            func create(_ request: LangSmithContracts4.V1.Platform.Tools.Request.Create) async throws(LangSmith.Failure) -> LangSmith.ToolsTool
            func get(handle: String) async throws(LangSmith.Failure) -> LangSmith.ToolsTool
            func update(handle: String, _ request: LangSmithContracts4.V1.Platform.Tools.Request.Update) async throws(LangSmith.Failure) -> LangSmith.ToolsTool
            func delete(handle: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Tools: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Tools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/tools"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Tools.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/tools"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Tools.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/tools"
        \.handle
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/tools"
        \.handle
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Tools.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/tools"
        \.handle
    }
}

extension LangSmithContracts4.V1.Platform.Tools {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Tools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var query: String?

        public init(limit: Int64? = nil, offset: Int64? = nil, query: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.query = query
        }
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var handle: String
        public var name: String
        public var parameters: JSON
        public var enabled: Bool?
        public var metadata: JSON?
        public var returns: JSON?

        public init(description: String, handle: String, name: String, parameters: JSON, enabled: Bool? = nil, metadata: JSON? = nil, returns: JSON? = nil) {
            self.description = description
            self.handle = handle
            self.name = name
            self.parameters = parameters
            self.enabled = enabled
            self.metadata = metadata
            self.returns = returns
        }
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var metadata: JSON?
        public var name: String?
        public var parameters: JSON?
        public var returns: JSON?

        public init(description: String? = nil, enabled: Bool? = nil, metadata: JSON? = nil, name: String? = nil, parameters: JSON? = nil, returns: JSON? = nil) {
            self.description = description
            self.enabled = enabled
            self.metadata = metadata
            self.name = name
            self.parameters = parameters
            self.returns = returns
        }
    }
}
