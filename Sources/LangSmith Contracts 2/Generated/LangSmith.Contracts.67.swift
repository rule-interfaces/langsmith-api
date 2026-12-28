public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            var run: LangSmithContracts2.V1.Public.Run { get }
            var runs: LangSmithContracts2.V1.Public.Runs { get }
            var feedbacks: LangSmithContracts2.V1.Public.Feedbacks { get }
            var datasets: LangSmithContracts2.V1.Public.Datasets { get }
            var examples: LangSmithContracts2.V1.Public.Examples { get }
            var schemas: LangSmithContracts2.V1.Public.Schemas { get }
        }
    }
}

extension LangSmithContracts2.V1.Public: HTTP.Interface {}
