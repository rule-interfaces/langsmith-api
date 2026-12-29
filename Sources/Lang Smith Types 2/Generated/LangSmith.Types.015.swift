public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantForUser: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var displayName: String
        public var isPersonal: Bool
        public var isDeleted: Bool
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tenantHandle: String?
        public var dataPlaneUrl: String?
        public var dataPlaneName: String?
        public var dataPlaneRegion: String?
        public var dataPlaneFrontendEnabled: Bool?
        public var readOnly: Bool?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleName: String?
        public var permissions: [String]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            displayName: String,
            isPersonal: Bool,
            isDeleted: Bool,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tenantHandle: String? = nil,
            dataPlaneUrl: String? = nil,
            dataPlaneName: String? = nil,
            dataPlaneRegion: String? = nil,
            dataPlaneFrontendEnabled: Bool? = nil,
            readOnly: Bool? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleName: String? = nil,
            permissions: [String]? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.displayName = displayName
            self.isPersonal = isPersonal
            self.isDeleted = isDeleted
            self.organizationId = organizationId
            self.tenantHandle = tenantHandle
            self.dataPlaneUrl = dataPlaneUrl
            self.dataPlaneName = dataPlaneName
            self.dataPlaneRegion = dataPlaneRegion
            self.dataPlaneFrontendEnabled = dataPlaneFrontendEnabled
            self.readOnly = readOnly
            self.roleId = roleId
            self.roleName = roleName
            self.permissions = permissions
        }
    }
}
