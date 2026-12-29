public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts3.V1.Prompts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvokePrompt: InvokePrompt.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts3.V1.Prompts.InvokePrompt.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Prompts.InvokePrompt: HTTP.Interface {}

extension LangSmithContracts3.V1.Prompts.InvokePrompt.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/prompts/invoke_prompt"
        HTTP.Body.json(LangSmithContracts3.V1.Prompts.InvokePrompt.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.Prompts.InvokePrompt {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.Prompts.InvokePrompt.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var messages: [[JSON]]
        public var templateFormat: String
        public var inputs: JSON

        public init(messages: [[JSON]], templateFormat: String, inputs: JSON) {
            self.messages = messages
            self.templateFormat = templateFormat
            self.inputs = inputs
        }
    }
}
