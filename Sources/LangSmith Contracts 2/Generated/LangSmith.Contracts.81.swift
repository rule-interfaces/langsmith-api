public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ace: Ace.Interface, Sendable {
        public protocol Interface {
            var execute: LangSmithContracts2.V1.Ace.Execute { get }
        }
    }
}

extension LangSmithContracts2.V1.Ace: HTTP.Interface {}
