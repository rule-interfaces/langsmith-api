public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorStructuredOutput: Hashable, Sendable, JSON.Coded {
        public var hubRef: String?
        public var prompt: [[JSON]]?
        public var templateFormat: String?
        public var schema: JSON?
        public var variableMapping: [String: String]?
        public var model: JSON?
        public var playgroundSettingsId: String?

        public init(
            hubRef: String? = nil,
            prompt: [[JSON]]? = nil,
            templateFormat: String? = nil,
            schema: JSON? = nil,
            variableMapping: [String: String]? = nil,
            model: JSON? = nil,
            playgroundSettingsId: String? = nil
        ) {
            self.hubRef = hubRef
            self.prompt = prompt
            self.templateFormat = templateFormat
            self.schema = schema
            self.variableMapping = variableMapping
            self.model = model
            self.playgroundSettingsId = playgroundSettingsId
        }
    }
}
