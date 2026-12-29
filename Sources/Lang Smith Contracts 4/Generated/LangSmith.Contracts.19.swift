public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            var defaultModel: LangSmithContracts4.V1.Platform.Features.DefaultModel { get }
            var disabledModels: LangSmithContracts4.V1.Platform.Features.DisabledModels { get }
            func list() async throws(LangSmith.Failure) -> [LangSmith.FeaturesFeatureConfig]
        }
    }
}

extension LangSmithContracts4.V1.Platform.Features: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Features.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/features"
    }
}
