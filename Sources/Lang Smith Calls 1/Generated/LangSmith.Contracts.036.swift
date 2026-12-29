public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tabs: Tabs.Interface, Sendable {
        public protocol Interface {
            func create(
                name: String,
                attachmentId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserTab
            func delete(name: String, attachmentId: String, tabId: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/browsers"
        \.name
        "attachments"
        \.attachmentId
        "tabs"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Request.Create.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sandboxes/browsers"
        \.name
        "attachments"
        \.attachmentId
        "tabs"
        \.tabId
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}
