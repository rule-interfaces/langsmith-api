public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.Features {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DisabledModels: DisabledModels.Interface, Sendable {
        public protocol Interface {
            func replace(feature: String, _ request: LangSmithContracts4.V1.Platform.Features.DisabledModels.Request.Replace) async throws(LangSmith.Failure)
            func delete(feature: String, model: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Features.DisabledModels: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Features.DisabledModels.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/platform/features"
        \.feature
        "disabled-models"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Features.DisabledModels.Request.Replace.self)
    }
}

extension LangSmithContracts4.V1.Platform.Features.DisabledModels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/features"
        \.feature
        "disabled-models"
        \.model
    }
}

extension LangSmithContracts4.V1.Platform.Features.DisabledModels {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Features.DisabledModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var model: String?

        public init(model: String? = nil) {
            self.model = model
        }
    }
}
