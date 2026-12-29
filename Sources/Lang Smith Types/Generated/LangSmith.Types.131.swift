public import JSON
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    public enum DataPlanesCreateDataPlaneRequest: Hashable, Sendable, JSON.Coded {
        indirect case dataPlanesCreateDataPlaneRequestAws(LangSmith.DataPlanesCreateDataPlaneRequestAws)
        indirect case dataPlanesCreateDataPlaneRequestAzure(LangSmith.DataPlanesCreateDataPlaneRequestAzure)
        indirect case dataPlanesCreateDataPlaneRequestGcp(LangSmith.DataPlanesCreateDataPlaneRequestGCP)
        case other(JSON)
    }
}

extension LangSmith.DataPlanesCreateDataPlaneRequest {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["azure_entra_tenant_id", "name", "region", "resource_group_id", "vpc_cidr"]) {
                    return .dataPlanesCreateDataPlaneRequestAzure(try LangSmith.DataPlanesCreateDataPlaneRequestAzure.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["gcp_project_id", "name", "provisioner_service_account", "region", "vpc_cidr"]) {
                    return .dataPlanesCreateDataPlaneRequestGcp(try LangSmith.DataPlanesCreateDataPlaneRequestGCP.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["name", "region", "role_arn"]) {
                    return .dataPlanesCreateDataPlaneRequestAws(try LangSmith.DataPlanesCreateDataPlaneRequestAws.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dataPlanesCreateDataPlaneRequestAws(let value): try LangSmith.DataPlanesCreateDataPlaneRequestAws.coder.json(value)
                case .dataPlanesCreateDataPlaneRequestAzure(let value): try LangSmith.DataPlanesCreateDataPlaneRequestAzure.coder.json(value)
                case .dataPlanesCreateDataPlaneRequestGcp(let value): try LangSmith.DataPlanesCreateDataPlaneRequestGCP.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
