public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantsTenant: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var dataPlaneName: String?
        public var dataPlaneRegion: String?
        public var dataPlaneUrl: String?
        public var id: String?
        public var isPersonal: Bool?
        public var name: String?
        public var organizationId: String?
        public var permissions: [String]?
        public var tenantHandle: String?

        public init(
            createdAt: String? = nil,
            dataPlaneName: String? = nil,
            dataPlaneRegion: String? = nil,
            dataPlaneUrl: String? = nil,
            id: String? = nil,
            isPersonal: Bool? = nil,
            name: String? = nil,
            organizationId: String? = nil,
            permissions: [String]? = nil,
            tenantHandle: String? = nil
        ) {
            self.createdAt = createdAt
            self.dataPlaneName = dataPlaneName
            self.dataPlaneRegion = dataPlaneRegion
            self.dataPlaneUrl = dataPlaneUrl
            self.id = id
            self.isPersonal = isPersonal
            self.name = name
            self.organizationId = organizationId
            self.permissions = permissions
            self.tenantHandle = tenantHandle
        }
    }
}
