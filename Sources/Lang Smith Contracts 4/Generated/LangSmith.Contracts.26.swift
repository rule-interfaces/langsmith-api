public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hub: Hub.Interface, Sendable {
        public protocol Interface {
            var repos: LangSmithContracts4.V1.Platform.Hub.Repos { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub: HTTP.Interface {}
