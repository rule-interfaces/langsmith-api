public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesStructuredEvaluator: Hashable, Sendable, JSON.Coded {
        public var hubRef: String?
        public var model: JSON?
        public var playgroundSettingsId: String?
        public var prompt: [[String]]?
        public var schema: JSON?
        public var templateFormat: String?
        public var variableMapping: [String: String]?

        public init(
            hubRef: String? = nil,
            model: JSON? = nil,
            playgroundSettingsId: String? = nil,
            prompt: [[String]]? = nil,
            schema: JSON? = nil,
            templateFormat: String? = nil,
            variableMapping: [String: String]? = nil
        ) {
            self.hubRef = hubRef
            self.model = model
            self.playgroundSettingsId = playgroundSettingsId
            self.prompt = prompt
            self.schema = schema
            self.templateFormat = templateFormat
            self.variableMapping = variableMapping
        }
    }
}
