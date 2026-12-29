public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Workspaces.Current.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [LangSmith.ListTagsForResourceRequest]) async throws(LangSmith.Failure) -> [String: [LangSmith.TagKeyWithValuesAndTaggings]]
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Resources: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Resources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces/current/tags/resources"
        HTTP.Body.json([LangSmith.ListTagsForResourceRequest].self)
    }
}
