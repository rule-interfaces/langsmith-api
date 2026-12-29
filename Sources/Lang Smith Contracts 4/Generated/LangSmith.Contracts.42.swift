public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.OrgsOrganizationInfo
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Info: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Info.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/info"
    }
}
