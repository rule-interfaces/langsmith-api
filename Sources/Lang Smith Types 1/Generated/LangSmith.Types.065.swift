public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct DemoConfig: Hashable, Sendable, JSON.Coded {
        public var messageIndex: Int64
        public var metaprompt: JSON
        public var examples: [JSON]
        public var overallFeedback: String?

        public init(messageIndex: Int64, metaprompt: JSON, examples: [JSON], overallFeedback: String? = nil) {
            self.messageIndex = messageIndex
            self.metaprompt = metaprompt
            self.examples = examples
            self.overallFeedback = overallFeedback
        }
    }
}
