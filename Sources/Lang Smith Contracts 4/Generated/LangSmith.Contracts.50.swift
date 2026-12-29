public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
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

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WorkspaceMembers: WorkspaceMembers.Interface, Sendable {
        public protocol Interface {
            func list(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupWorkspaceMembersResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "workspace-members"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers.Request {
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
