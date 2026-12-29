public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts3.V1.OrgCharts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Section: Section.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> JSON
            func create() async throws(LangSmith.Failure) -> JSON
            func get(sectionId: String) async throws(LangSmith.Failure) -> JSON
            func update(sectionId: String) async throws(LangSmith.Failure) -> JSON
            func delete(sectionId: String) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.OrgCharts.Section: HTTP.Interface {}

extension LangSmithContracts3.V1.OrgCharts.Section.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org-charts/section"
    }
}

extension LangSmithContracts3.V1.OrgCharts.Section.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org-charts/section"
    }
}

extension LangSmithContracts3.V1.OrgCharts.Section.GetSectionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org-charts/section"
        \.sectionId
    }
}

extension LangSmithContracts3.V1.OrgCharts.Section.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/org-charts/section"
        \.sectionId
    }
}

extension LangSmithContracts3.V1.OrgCharts.Section.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/org-charts/section"
        \.sectionId
    }
}
