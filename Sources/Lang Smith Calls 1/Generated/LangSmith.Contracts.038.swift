public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Load: Load.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(name: String) async throws(LangSmith.Failure) -> LangSmith.SandboxesLoadBrowserExtensionsResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions.Load: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions.Load.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/browsers"
        \.name
        "extensions/load"
    }
}
