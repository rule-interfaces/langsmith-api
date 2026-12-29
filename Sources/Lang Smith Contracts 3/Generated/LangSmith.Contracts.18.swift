public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts3.V1.OrgCharts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create() async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.OrgCharts.Create: HTTP.Interface {}

extension LangSmithContracts3.V1.OrgCharts.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org-charts/create"
    }
}
