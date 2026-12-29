public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ops: Ops.Interface, Sendable {
        public protocol Interface {
            var backfills: LangSmithContracts4.V1.Platform.Ops.Backfills { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Ops: HTTP.Interface {}
