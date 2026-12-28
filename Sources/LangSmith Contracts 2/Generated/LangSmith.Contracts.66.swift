public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts2.V1.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            var messageJson: LangSmithContracts2.V1.Public.Schemas.MessageJson { get }
            var tooldefJson: LangSmithContracts2.V1.Public.Schemas.TooldefJson { get }
        }
    }
}

extension LangSmithContracts2.V1.Public.Schemas: HTTP.Interface {}
