public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TtlSettings: TtlSettings.Interface, Sendable {
        public protocol Interface {
            func list() async throws(LangSmith.Failure) -> [LangSmith.TTLSettings]
            func replace(_ request: LangSmithContracts1.V1.Orgs.TtlSettings.Request.Replace) async throws(LangSmith.Failure) -> LangSmith.TTLSettings
        }
    }
}

extension LangSmithContracts1.V1.Orgs.TtlSettings: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.TtlSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/ttl-settings"
    }
}

extension LangSmithContracts1.V1.Orgs.TtlSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/orgs/ttl-settings"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.TtlSettings.Request.Replace.self)
    }
}

extension LangSmithContracts1.V1.Orgs.TtlSettings {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.TtlSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultTraceTier: LangSmithContracts1.V1.Orgs.TtlSettings.Request.Replace.DefaultTraceTier
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var applyToAllProjects: Bool?

        public init(
            defaultTraceTier: LangSmithContracts1.V1.Orgs.TtlSettings.Request.Replace.DefaultTraceTier,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            applyToAllProjects: Bool? = nil
        ) {
            self.defaultTraceTier = defaultTraceTier
            self.tenantId = tenantId
            self.applyToAllProjects = applyToAllProjects
        }
    }
}

extension LangSmithContracts1.V1.Orgs.TtlSettings.Request.Replace.DefaultTraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "longlived": .longlived
            case "shortlived": .shortlived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longlived: "longlived"
        case .shortlived: "shortlived"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts1.V1.Orgs.TtlSettings.Request.Replace {
    public enum DefaultTraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlived
        case shortlived
        case other(String)
    }
}
