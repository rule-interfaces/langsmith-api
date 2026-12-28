public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts1.V1.Orgs.Current.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Basic: Basic.Interface, Sendable {
        public protocol Interface {
            var batch: LangSmithContracts1.V1.Orgs.Current.Members.Basic.Batch { get }
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Basic: HTTP.Interface {}
