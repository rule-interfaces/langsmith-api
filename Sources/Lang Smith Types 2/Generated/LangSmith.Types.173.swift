public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksSlackHandoffResponse: Hashable, Sendable, JSON.Coded {
        public var botUserId: String
        public var message: String

        public init(botUserId: String, message: String) {
            self.botUserId = botUserId
            self.message = message
        }
    }
}
