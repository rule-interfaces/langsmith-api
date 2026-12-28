public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sql: Sql.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts.API.V2.Sql.Query { get }
        }
    }
}

extension LangSmithContracts.API.V2.Sql: HTTP.Interface {}
