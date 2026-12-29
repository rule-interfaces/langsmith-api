public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TtlSettingsTTLSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var isCustom: Bool?
        public var longlivedTtlDays: Int64?
        public var tenantId: String?

        public init(isCustom: Bool? = nil, longlivedTtlDays: Int64? = nil, tenantId: String? = nil) {
            self.isCustom = isCustom
            self.longlivedTtlDays = longlivedTtlDays
            self.tenantId = tenantId
        }
    }
}
