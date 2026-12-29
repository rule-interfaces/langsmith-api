public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts4.V1.Platform.McpVendors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(vendorSlug: String) async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeSettingsResponse
            func create(vendorSlug: String, _ request: LangSmithContracts4.V1.Platform.McpVendors.Settings.Request.Create) async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeSettingsResponse
            func replace(
                vendorSlug: String,
                _ request: LangSmithContracts4.V1.Platform.McpVendors.Settings.Request.Replace
            ) async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeSettingsResponse
            func delete(vendorSlug: String) async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeSettingsResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.Settings: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.McpVendors.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/mcp-vendors"
        \.vendorSlug
        "settings"
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/mcp-vendors"
        \.vendorSlug
        "settings"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.McpVendors.Settings.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/platform/mcp-vendors"
        \.vendorSlug
        "settings"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.McpVendors.Settings.Request.Replace.self)
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.Settings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/mcp-vendors"
        \.vendorSlug
        "settings"
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.Settings {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.McpVendors.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String?
        public var projectId: String?

        public init(organizationId: String? = nil, projectId: String? = nil) {
            self.organizationId = organizationId
            self.projectId = projectId
        }
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var organizationId: String?
        public var projectId: String?

        public init(organizationId: String? = nil, projectId: String? = nil) {
            self.organizationId = organizationId
            self.projectId = projectId
        }
    }
}
