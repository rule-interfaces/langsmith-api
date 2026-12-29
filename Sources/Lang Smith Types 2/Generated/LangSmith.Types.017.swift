public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct ModelPriceMapListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.ModelPriceMap]
        public var nextCursor: String?

        public init(items: [LangSmith.ModelPriceMap], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeSetupIntentResponse: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String

        public init(clientSecret: String) {
            self.clientSecret = clientSecret
        }
    }
}
