public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1.PromptWebhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts3.V1.PromptWebhooks.Test.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Test: HTTP.Interface {}

extension LangSmithContracts3.V1.PromptWebhooks.Test.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/prompt-webhooks/test"
        HTTP.Body.json(LangSmithContracts3.V1.PromptWebhooks.Test.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Test {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.PromptWebhooks.Test.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var webhook: LangSmith.PromptWebhookBase
        public var payload: LangSmith.PromptWebhookPayload

        public init(webhook: LangSmith.PromptWebhookBase, payload: LangSmith.PromptWebhookPayload) {
            self.webhook = webhook
            self.payload = payload
        }
    }
}
