public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts1.V1.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            var stats: LangSmithContracts1.V1.Workspaces.Current.Stats { get }
            var usageLimits: LangSmithContracts1.V1.Workspaces.Current.UsageLimits { get }
            var shared: LangSmithContracts1.V1.Workspaces.Current.Shared { get }
            var secrets: LangSmithContracts1.V1.Workspaces.Current.Secrets { get }
            var tagKeys: LangSmithContracts1.V1.Workspaces.Current.TagKeys { get }
            var taggings: LangSmithContracts1.V1.Workspaces.Current.Taggings { get }
            var tags: LangSmithContracts1.V1.Workspaces.Current.Tags { get }
            var members: LangSmithContracts1.V1.Workspaces.Current.Members { get }
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current: HTTP.Interface {}
