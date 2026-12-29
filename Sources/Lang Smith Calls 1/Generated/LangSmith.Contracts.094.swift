public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts.API.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataPlanes: DataPlanes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts.API.Orgs.Current.DataPlanes.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.DataPlanesListPublicDataPlanesResponse
            func create(_ request: LangSmith.DataPlanesCreateDataPlaneRequest) async throws(LangSmith.Failure) -> LangSmith.DataPlanesPublicDataPlane
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.DataPlanesPublicDataPlane
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts.API.Orgs.Current.DataPlanes.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.DataPlanesPublicDataPlane
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.DataPlanesPublicDataPlane
        }
    }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes: HTTP.Interface {}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs/current/data-planes"
        HTTP.Query.form(LangSmithContracts.API.Orgs.Current.DataPlanes.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs/current/data-planes"
        HTTP.Body.json(LangSmith.DataPlanesCreateDataPlaneRequest.self)
    }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs/current/data-planes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs/current/data-planes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts.API.Orgs.Current.DataPlanes.Request.Update.self)
    }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs/current/data-planes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes {
    public enum Request {}
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var view: LangSmithContracts.API.Orgs.Current.DataPlanes.Request.GetQuery.View?

        public init(view: LangSmithContracts.API.Orgs.Current.DataPlanes.Request.GetQuery.View? = nil) {
            self.view = view
        }
    }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var firewall: LangSmith.DataPlanesUpdateDataPlaneFirewallSettings?
        public var fleetOidc: LangSmith.DataPlanesUpdateDataPlaneFleetOIDCSettings?
        public var ingress: LangSmith.DataPlanesDataPlaneIngressSettings?
        public var maintenanceWindow: String?
        public var sandboxHosts: LangSmith.DataPlanesUpdateDataPlaneSandboxHostSettings?
        public var ttl: LangSmith.DataPlanesUpdateDataPlaneTTLSettings?

        public init(
            firewall: LangSmith.DataPlanesUpdateDataPlaneFirewallSettings? = nil,
            fleetOidc: LangSmith.DataPlanesUpdateDataPlaneFleetOIDCSettings? = nil,
            ingress: LangSmith.DataPlanesDataPlaneIngressSettings? = nil,
            maintenanceWindow: String? = nil,
            sandboxHosts: LangSmith.DataPlanesUpdateDataPlaneSandboxHostSettings? = nil,
            ttl: LangSmith.DataPlanesUpdateDataPlaneTTLSettings? = nil
        ) {
            self.firewall = firewall
            self.fleetOidc = fleetOidc
            self.ingress = ingress
            self.maintenanceWindow = maintenanceWindow
            self.sandboxHosts = sandboxHosts
            self.ttl = ttl
        }
    }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.Request.GetQuery.View {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.Orgs.Current.DataPlanes.Request.GetQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full = "FULL"
        case summary = "SUMMARY"
    }
}
