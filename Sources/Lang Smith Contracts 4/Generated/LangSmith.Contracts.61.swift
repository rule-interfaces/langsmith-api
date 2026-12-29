public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            var views: LangSmithContracts4.V1.Platform.Sessions.Issues.Views { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Issues: HTTP.Interface {}
