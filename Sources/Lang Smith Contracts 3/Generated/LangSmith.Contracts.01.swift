public import Coder
import Coder_Macros
import Form_IETF_RFC_4122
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
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.BulkExports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destinations: Destinations.Interface, Sendable {
        public protocol Interface {
            func list() async throws(LangSmith.Failure) -> [LangSmith.BulkExportDestination]
            func create(_ request: LangSmithContracts3.V1.BulkExports.Destinations.Request.Create) async throws(LangSmith.Failure) -> LangSmith.BulkExportDestination
            func get(destinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.BulkExportDestination
            func update(
                destinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts3.V1.BulkExports.Destinations.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.BulkExportDestination
            func delete(destinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts3.V1.BulkExports.Destinations: HTTP.Interface {}

extension LangSmithContracts3.V1.BulkExports.Destinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/bulk-exports/destinations"
    }
}

extension LangSmithContracts3.V1.BulkExports.Destinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/bulk-exports/destinations"
        HTTP.Body.json(LangSmithContracts3.V1.BulkExports.Destinations.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Destinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/bulk-exports/destinations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Destinations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/bulk-exports/destinations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts3.V1.BulkExports.Destinations.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Destinations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/bulk-exports/destinations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Destinations {
    public enum Request {}
}

extension LangSmithContracts3.V1.BulkExports.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmithContracts3.V1.BulkExports.Destinations.Request.Create.DestinationType.s3)
        public let destinationType: LangSmithContracts3.V1.BulkExports.Destinations.Request.Create.DestinationType
        public var displayName: String
        public var config: LangSmith.BulkExportDestinationS3Config
        public var credentials: LangSmith.BulkExportDestinationS3Credentials?

        public init(displayName: String, config: LangSmith.BulkExportDestinationS3Config, credentials: LangSmith.BulkExportDestinationS3Credentials? = nil) {
            self.displayName = displayName
            self.config = config
            self.credentials = credentials
            self.destinationType = .s3
        }

        private init(
            destinationType: LangSmithContracts3.V1.BulkExports.Destinations.Request.Create.DestinationType,
            displayName: String,
            config: LangSmith.BulkExportDestinationS3Config,
            credentials: LangSmith.BulkExportDestinationS3Credentials?
        ) {
            self.destinationType = destinationType
            self.displayName = displayName
            self.config = config
            self.credentials = credentials
        }
    }
}

extension LangSmithContracts3.V1.BulkExports.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var credentials: LangSmith.BulkExportDestinationS3Credentials?
        public var awsRoleArn: String?
        public var gcpWorkloadIdentityProvider: String?
        public var gcpServiceAccountEmail: String?
        public var outboundIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            credentials: LangSmith.BulkExportDestinationS3Credentials? = nil,
            awsRoleArn: String? = nil,
            gcpWorkloadIdentityProvider: String? = nil,
            gcpServiceAccountEmail: String? = nil,
            outboundIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.credentials = credentials
            self.awsRoleArn = awsRoleArn
            self.gcpWorkloadIdentityProvider = gcpWorkloadIdentityProvider
            self.gcpServiceAccountEmail = gcpServiceAccountEmail
            self.outboundIdentityId = outboundIdentityId
        }
    }
}

extension LangSmithContracts3.V1.BulkExports.Destinations.Request.Create.DestinationType {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.BulkExports.Destinations.Request.Create {
    public enum DestinationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}
