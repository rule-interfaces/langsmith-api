public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var tags: LangSmithContracts.API.Repos.Tags { get }
        }
    }
}

extension LangSmithContracts.API.Repos: HTTP.Interface {}
