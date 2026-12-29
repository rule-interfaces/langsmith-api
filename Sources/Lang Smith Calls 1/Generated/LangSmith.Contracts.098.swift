public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var history: LangSmithContracts.API.Repos.Tags.History { get }
        }
    }
}

extension LangSmithContracts.API.Repos.Tags: HTTP.Interface {}
