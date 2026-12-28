public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Platform: Platform.Interface, Sendable {
        public protocol Interface {
            var alerts: LangSmithContracts4.V1.Platform.Alerts { get }
            var annotationQueues: LangSmithContracts4.V1.Platform.AnnotationQueues { get }
            var datasets: LangSmithContracts4.V1.Platform.Datasets { get }
            var evaluators: LangSmithContracts4.V1.Platform.Evaluators { get }
            var features: LangSmithContracts4.V1.Platform.Features { get }
            var gatewayPolicies: LangSmithContracts4.V1.Platform.GatewayPolicies { get }
            var hub: LangSmithContracts4.V1.Platform.Hub { get }
            var issues: LangSmithContracts4.V1.Platform.Issues { get }
            var issuesAgent: LangSmithContracts4.V1.Platform.IssuesAgent { get }
            var mcpVendors: LangSmithContracts4.V1.Platform.McpVendors { get }
            var oauth: LangSmithContracts4.V1.Platform.Oauth { get }
            var ops: LangSmithContracts4.V1.Platform.Ops { get }
            var orgs: LangSmithContracts4.V1.Platform.Orgs { get }
            var productFeedbacks: LangSmithContracts4.V1.Platform.ProductFeedbacks { get }
            var sessions: LangSmithContracts4.V1.Platform.Sessions { get }
            var tools: LangSmithContracts4.V1.Platform.Tools { get }
            var tracingViews: LangSmithContracts4.V1.Platform.TracingViews { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform: HTTP.Interface {}
