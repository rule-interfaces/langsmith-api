public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunsQueryValidationResponse: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var errors: [LangSmith.RunsQueryValidationError]?

        public init(valid: Bool, errors: [LangSmith.RunsQueryValidationError]? = nil) {
            self.valid = valid
            self.errors = errors
        }
    }
}
