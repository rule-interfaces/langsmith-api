public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiSearch: AiSearch.Interface, Sendable {
        public protocol Interface {
            var parse: LangSmithContracts.API.V2.AiSearch.Parse { get }
        }
    }
}

extension LangSmithContracts.API.V2.AiSearch: HTTP.Interface {}
