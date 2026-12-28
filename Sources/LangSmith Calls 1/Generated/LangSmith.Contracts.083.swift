public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            var providers: LangSmithContracts.API.Me.Providers { get }
        }
    }
}

extension LangSmithContracts.API.Me: HTTP.Interface {}
