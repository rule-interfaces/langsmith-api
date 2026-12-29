public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes.Boxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceUrls: ServiceUrls.Interface, Sendable {
        public protocol Interface {
            func list(name: String, _ query: LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.SandboxesServiceURLGrantListResponse
            func delete(name: String, _ query: LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Request.DeleteQuery) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/boxes"
        \.name
        "service-urls"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sandboxes/boxes"
        \.name
        "service-urls"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Request.DeleteQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var port: Int64?

        public init(port: Int64? = nil) {
            self.port = port
        }
    }
}
