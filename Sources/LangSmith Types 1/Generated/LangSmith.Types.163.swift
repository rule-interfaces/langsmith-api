public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthzInternalCondition: Hashable, Sendable, JSON.Coded {
        public var attributeKey: String?
        public var attributeName: LangSmith.AuthzInternalCondition.AttributeName?
        public var attributeValue: String?
        public var `operator`: LangSmith.AuthzInternalCondition.Operator?

        public init(
            attributeKey: String? = nil,
            attributeName: LangSmith.AuthzInternalCondition.AttributeName? = nil,
            attributeValue: String? = nil,
            operator: LangSmith.AuthzInternalCondition.Operator? = nil
        ) {
            self.attributeKey = attributeKey
            self.attributeName = attributeName
            self.attributeValue = attributeValue
            self.`operator` = `operator`
        }
    }
}

extension LangSmith.AuthzInternalCondition.AttributeName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "resource_tag_key": .resourceTagKey
            case "root_run_metadata": .rootRunMetadata
            case "root_run_ls_user_id": .rootRunLsUserId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resourceTagKey: "resource_tag_key"
        case .rootRunMetadata: "root_run_metadata"
        case .rootRunLsUserId: "root_run_ls_user_id"
        case .other(let value): value
        }
    }
}

extension LangSmith.AuthzInternalCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "not_equals": .notEquals
            case "equals_ignore_case": .equalsIgnoreCase
            case "not_equals_ignore_case": .notEqualsIgnoreCase
            case "matches": .matches
            case "not_matches": .notMatches
            case "equals_if_exists": .equalsIfExists
            case "not_equals_if_exists": .notEqualsIfExists
            case "equals_ignore_case_if_exists": .equalsIgnoreCaseIfExists
            case "not_equals_ignore_case_if_exists": .notEqualsIgnoreCaseIfExists
            case "matches_if_exists": .matchesIfExists
            case "not_matches_if_exists": .notMatchesIfExists
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .notEquals: "not_equals"
        case .equalsIgnoreCase: "equals_ignore_case"
        case .notEqualsIgnoreCase: "not_equals_ignore_case"
        case .matches: "matches"
        case .notMatches: "not_matches"
        case .equalsIfExists: "equals_if_exists"
        case .notEqualsIfExists: "not_equals_if_exists"
        case .equalsIgnoreCaseIfExists: "equals_ignore_case_if_exists"
        case .notEqualsIgnoreCaseIfExists: "not_equals_ignore_case_if_exists"
        case .matchesIfExists: "matches_if_exists"
        case .notMatchesIfExists: "not_matches_if_exists"
        case .other(let value): value
        }
    }
}

extension LangSmith.AuthzInternalCondition {
    public enum AttributeName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resourceTagKey
        case rootRunMetadata
        case rootRunLsUserId
        case other(String)
    }
}

extension LangSmith.AuthzInternalCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case notEquals
        case equalsIgnoreCase
        case notEqualsIgnoreCase
        case matches
        case notMatches
        case equalsIfExists
        case notEqualsIfExists
        case equalsIgnoreCaseIfExists
        case notEqualsIgnoreCaseIfExists
        case matchesIfExists
        case notMatchesIfExists
        case other(String)
    }
}
