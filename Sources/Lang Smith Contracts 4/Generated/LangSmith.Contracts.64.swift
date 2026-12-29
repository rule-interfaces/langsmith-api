public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Tools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Id: Id.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(LangSmith.Failure) -> LangSmith.ToolsTool
            func update(id: String, _ request: LangSmithContracts4.V1.Platform.Tools.Id.Request.Update) async throws(LangSmith.Failure) -> LangSmith.ToolsTool
            func delete(id: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Id: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Tools.Id.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/tools/id"
        \.id
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Id.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/tools/id"
        \.id
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Tools.Id.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Id.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/tools/id"
        \.id
    }
}

extension LangSmithContracts4.V1.Platform.Tools.Id {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Tools.Id.Request {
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
