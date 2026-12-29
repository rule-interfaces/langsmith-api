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

extension LangSmithContracts4.V1.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var current: LangSmithContracts4.V1.Fleet.Users.Current { get }
            func list(_ query: LangSmithContracts4.V1.Fleet.Users.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.UsersListResponse
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Users: HTTP.Interface {}

extension LangSmithContracts4.V1.Fleet.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/users"
        HTTP.Query.form(LangSmithContracts4.V1.Fleet.Users.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Users {
    public enum Request {}
}

extension LangSmithContracts4.V1.Fleet.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var pageSize: Int64?
        public var cursor: String?

        public init(search: String? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.search = search
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
