public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts.API.V2.Runs.Users.Query { get }
        }
    }
}

extension LangSmithContracts.API.V2.Runs.Users: HTTP.Interface {}
