public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts.API.Me {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func get(providerType: String) async throws(LangSmith.Failure) -> String
        }
    }
}

extension LangSmithContracts.API.Me.Providers: HTTP.Interface {}

extension LangSmithContracts.API.Me.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "me/providers"
        \.providerType
    }
}
