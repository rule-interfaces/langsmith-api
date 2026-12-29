public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var examples: LangSmithContracts4.V1.Platform.Datasets.Examples { get }
            var experimentViewOverrides: LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets: HTTP.Interface {}
