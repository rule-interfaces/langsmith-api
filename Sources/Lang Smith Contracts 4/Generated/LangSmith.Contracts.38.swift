public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform.Ops {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backfills: Backfills.Interface, Sendable {
        public protocol Interface {
            var restart: LangSmithContracts4.V1.Platform.Ops.Backfills.Restart { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Ops.Backfills: HTTP.Interface {}
