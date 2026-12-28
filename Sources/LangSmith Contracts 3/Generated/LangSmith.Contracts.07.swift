public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prompts: Prompts.Interface, Sendable {
        public protocol Interface {
            var invokePrompt: LangSmithContracts3.V1.Prompts.InvokePrompt { get }
        }
    }
}

extension LangSmithContracts3.V1.Prompts: HTTP.Interface {}
