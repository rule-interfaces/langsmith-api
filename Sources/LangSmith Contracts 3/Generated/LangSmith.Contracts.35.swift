public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            var lsUserId: LangSmithContracts3.V1.Me.LsUserId { get }
        }
    }
}

extension LangSmithContracts3.V1.Me: HTTP.Interface {}
