public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantShareTokensResponse: Hashable, Sendable, JSON.Coded {
        public var entities: [LangSmith.TenantShareTokensResponse.Entities]

        public init(entities: [LangSmith.TenantShareTokensResponse.Entities]) {
            self.entities = entities
        }
    }
}

extension LangSmith.TenantShareTokensResponse.Entities {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("thread") { return .tenantShareThreadToken(try LangSmith.TenantShareThreadToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("run") { return .tenantShareRunToken(try LangSmith.TenantShareRunToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dataset") { return .tenantShareDatasetToken(try LangSmith.TenantShareDatasetToken.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tenantShareRunToken(let value): try LangSmith.TenantShareRunToken.coder.json(value)
                case .tenantShareDatasetToken(let value): try LangSmith.TenantShareDatasetToken.coder.json(value)
                case .tenantShareThreadToken(let value): try LangSmith.TenantShareThreadToken.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.TenantShareTokensResponse {
    public enum Entities: Hashable, Sendable, JSON.Coded {
        indirect case tenantShareRunToken(LangSmith.TenantShareRunToken)
        indirect case tenantShareDatasetToken(LangSmith.TenantShareDatasetToken)
        indirect case tenantShareThreadToken(LangSmith.TenantShareThreadToken)
        case other(JSON)
    }
}
