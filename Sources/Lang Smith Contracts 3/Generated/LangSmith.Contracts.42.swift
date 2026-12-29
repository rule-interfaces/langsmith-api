public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var handle: LangSmithContracts3.V1.Settings.Handle { get }
            func get() async throws(LangSmith.Failure) -> LangSmith.TenantForUser
        }
    }
}

extension LangSmithContracts3.V1.Settings: HTTP.Interface {}

extension LangSmithContracts3.V1.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/settings"
    }
}
