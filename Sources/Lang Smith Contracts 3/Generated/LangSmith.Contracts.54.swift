public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Hub {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.HubEnvironmentsHubEnvironmentsModel
            func create(_ request: LangSmithContracts3.V1.Hub.Environments.Request.Create) async throws(LangSmith.Failure) -> LangSmith.HubEnvironmentsHubEnvironmentsModel
            func update(id: String, _ request: LangSmithContracts3.V1.Hub.Environments.Request.Update) async throws(LangSmith.Failure) -> LangSmith.HubEnvironmentsHubEnvironmentsModel
            func delete(id: String) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts3.V1.Hub.Environments: HTTP.Interface {}

extension LangSmithContracts3.V1.Hub.Environments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/hub/environments"
    }
}

extension LangSmithContracts3.V1.Hub.Environments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/hub/environments"
        HTTP.Body.json(LangSmithContracts3.V1.Hub.Environments.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Hub.Environments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/hub/environments"
        \.id
        HTTP.Body.json(LangSmithContracts3.V1.Hub.Environments.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.Hub.Environments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/hub/environments"
        \.id
    }
}

extension LangSmithContracts3.V1.Hub.Environments {
    public enum Request {}
}

extension LangSmithContracts3.V1.Hub.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var environments: [LangSmith.HubEnvironmentsEnvironmentEntry]

        public init(environments: [LangSmith.HubEnvironmentsEnvironmentEntry]) {
            self.environments = environments
        }
    }
}

extension LangSmithContracts3.V1.Hub.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var environments: [LangSmith.HubEnvironmentsEnvironmentEntry]

        public init(environments: [LangSmith.HubEnvironmentsEnvironmentEntry]) {
            self.environments = environments
        }
    }
}
