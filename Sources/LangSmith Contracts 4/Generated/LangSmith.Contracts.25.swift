public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform.Hub {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var directories: LangSmithContracts4.V1.Platform.Hub.Repos.Directories { get }
            var files: LangSmithContracts4.V1.Platform.Hub.Repos.Files { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos: HTTP.Interface {}
