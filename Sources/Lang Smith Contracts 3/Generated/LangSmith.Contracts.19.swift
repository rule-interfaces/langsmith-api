public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgCharts: OrgCharts.Interface, Sendable {
        public protocol Interface {
            var section: LangSmithContracts3.V1.OrgCharts.Section { get }
            var preview: LangSmithContracts3.V1.OrgCharts.Preview { get }
            var create: LangSmithContracts3.V1.OrgCharts.Create { get }
            func createOrgCharts() async throws(LangSmith.Failure) -> JSON
            func get(chartId: String) async throws(LangSmith.Failure) -> JSON
            func update(chartId: String) async throws(LangSmith.Failure) -> JSON
            func delete(chartId: String) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.OrgCharts: HTTP.Interface {}

extension LangSmithContracts3.V1.OrgCharts.CreateOrgCharts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org-charts"
    }
}

extension LangSmithContracts3.V1.OrgCharts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v1/org-charts/create", "api/v1/org-charts/preview", "api/v1/org-charts/section")
        "api/v1/org-charts"
        \.chartId
    }
}

extension LangSmithContracts3.V1.OrgCharts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/org-charts"
        \.chartId
    }
}

extension LangSmithContracts3.V1.OrgCharts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/org-charts"
        \.chartId
    }
}
