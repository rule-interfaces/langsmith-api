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
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            var tenants: LangSmithContracts4.V1.Fleet.Orgs.Tenants { get }
            func list(_ query: LangSmithContracts4.V1.Fleet.Orgs.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.OrgsListOrgsResponse
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Orgs: HTTP.Interface {}

extension LangSmithContracts4.V1.Fleet.Orgs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/orgs"
        HTTP.Query.form(LangSmithContracts4.V1.Fleet.Orgs.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Orgs {
    public enum Request {}
}

extension LangSmithContracts4.V1.Fleet.Orgs.Request {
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
