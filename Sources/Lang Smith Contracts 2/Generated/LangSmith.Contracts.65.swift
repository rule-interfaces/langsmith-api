public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Public.Schemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TooldefJson: TooldefJson.Interface, Sendable {
        public protocol Interface {
            func get(version: String) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Public.Schemas.TooldefJson: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Schemas.TooldefJson.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public/schemas"
        \.version
        "tooldef.json"
    }
}
