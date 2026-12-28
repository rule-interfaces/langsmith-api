public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hub: Hub.Interface, Sendable {
        public protocol Interface {
            var environments: LangSmithContracts3.V1.Hub.Environments { get }
        }
    }
}

extension LangSmithContracts3.V1.Hub: HTTP.Interface {}
