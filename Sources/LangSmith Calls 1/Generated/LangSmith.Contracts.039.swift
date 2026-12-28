public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2.Sandboxes.Browsers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extensions: Extensions.Interface, Sendable {
        public protocol Interface {
            var load: LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions.Load { get }
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions: HTTP.Interface {}
