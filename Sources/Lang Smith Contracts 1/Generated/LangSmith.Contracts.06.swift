public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Sessions.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clusters: Clusters.Interface, Sendable {
        public protocol Interface {
            func get(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(LangSmith.Failure) -> LangSmith.GetRunClusterResponse
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Clusters: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Insights.Clusters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
