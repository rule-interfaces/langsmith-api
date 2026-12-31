public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthzInternalAccessPolicy: Hashable, Sendable, JSON.Coded {
        public var conditionGroups: [LangSmith.AuthzInternalConditionGroup]?
        public var createdAt: String?
        public var description: String?
        public var effect: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var name: String?
        public var roleIds: [String]?
        public var updatedAt: String?

        public init(
            conditionGroups: [LangSmith.AuthzInternalConditionGroup]? = nil,
            createdAt: String? = nil,
            description: String? = nil,
            effect: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            name: String? = nil,
            roleIds: [String]? = nil,
            updatedAt: String? = nil
        ) {
            self.conditionGroups = conditionGroups
            self.createdAt = createdAt
            self.description = description
            self.effect = effect
            self.expiresAt = expiresAt
            self.id = id
            self.name = name
            self.roleIds = roleIds
            self.updatedAt = updatedAt
        }
    }
}
