public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TtlSettings: TtlSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.TtlSettingsTTLSettingsResponse
            func replace(_ request: LangSmithContracts.API.Workspaces.Current.TtlSettings.Request.Replace) async throws(LangSmith.Failure) -> LangSmith.TtlSettingsTTLSettingsResponse
        }
    }
}

extension LangSmithContracts.API.Workspaces.Current.TtlSettings: HTTP.Interface {}

extension LangSmithContracts.API.Workspaces.Current.TtlSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "workspaces/current/ttl-settings"
    }
}

extension LangSmithContracts.API.Workspaces.Current.TtlSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "workspaces/current/ttl-settings"
        HTTP.Body.json(LangSmithContracts.API.Workspaces.Current.TtlSettings.Request.Replace.self)
    }
}

extension LangSmithContracts.API.Workspaces.Current.TtlSettings {
    public enum Request {}
}

extension LangSmithContracts.API.Workspaces.Current.TtlSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var longlivedTtlDays: Int64?

        public init(longlivedTtlDays: Int64? = nil) {
            self.longlivedTtlDays = longlivedTtlDays
        }
    }
}
