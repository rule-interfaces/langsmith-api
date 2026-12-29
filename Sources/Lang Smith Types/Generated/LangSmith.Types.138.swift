public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCSFApiActivity: Hashable, Sendable, JSON.Coded {
        public var classUid: Int64
        public let className: LangSmith.OCSFApiActivity.ClassName
        public var categoryUid: Int64
        public let categoryName: LangSmith.OCSFApiActivity.CategoryName
        public var severityId: Int64
        public var typeUid: Int64
        public var activityId: Int64
        public var activityName: String
        public var statusId: Int64
        public var status: String
        public var time: Int64
        public var metadata: LangSmith.OCSFMetadata
        public var api: LangSmith.OCSFApi
        public var httpRequest: LangSmith.OCSFHttpRequest
        public var httpResponse: LangSmith.OCSFHttpResponse
        public var actor: LangSmith.OCSFActor
        public var srcEndpoint: LangSmith.OCSFEndpoint
        public var resources: [LangSmith.OCSFResourceDetails]
        public var unmapped: LangSmith.OCSFUnmapped

        @inline(never)
        public init(
            classUid: Int64,
            categoryUid: Int64,
            severityId: Int64,
            typeUid: Int64,
            activityId: Int64,
            activityName: String,
            statusId: Int64,
            status: String,
            time: Int64,
            metadata: LangSmith.OCSFMetadata,
            api: LangSmith.OCSFApi,
            httpRequest: LangSmith.OCSFHttpRequest,
            httpResponse: LangSmith.OCSFHttpResponse,
            actor: LangSmith.OCSFActor,
            srcEndpoint: LangSmith.OCSFEndpoint,
            resources: [LangSmith.OCSFResourceDetails],
            unmapped: LangSmith.OCSFUnmapped
        ) {
            self.classUid = classUid
            self.categoryUid = categoryUid
            self.severityId = severityId
            self.typeUid = typeUid
            self.activityId = activityId
            self.activityName = activityName
            self.statusId = statusId
            self.status = status
            self.time = time
            self.metadata = metadata
            self.api = api
            self.httpRequest = httpRequest
            self.httpResponse = httpResponse
            self.actor = actor
            self.srcEndpoint = srcEndpoint
            self.resources = resources
            self.unmapped = unmapped
            self.className = .apiActivity
            self.categoryName = .applicationActivity
        }

        private init(
            classUid: Int64,
            className: LangSmith.OCSFApiActivity.ClassName,
            categoryUid: Int64,
            categoryName: LangSmith.OCSFApiActivity.CategoryName,
            severityId: Int64,
            typeUid: Int64,
            activityId: Int64,
            activityName: String,
            statusId: Int64,
            status: String,
            time: Int64,
            metadata: LangSmith.OCSFMetadata,
            api: LangSmith.OCSFApi,
            httpRequest: LangSmith.OCSFHttpRequest,
            httpResponse: LangSmith.OCSFHttpResponse,
            actor: LangSmith.OCSFActor,
            srcEndpoint: LangSmith.OCSFEndpoint,
            resources: [LangSmith.OCSFResourceDetails],
            unmapped: LangSmith.OCSFUnmapped
        ) {
            self.classUid = classUid
            self.className = className
            self.categoryUid = categoryUid
            self.categoryName = categoryName
            self.severityId = severityId
            self.typeUid = typeUid
            self.activityId = activityId
            self.activityName = activityName
            self.statusId = statusId
            self.status = status
            self.time = time
            self.metadata = metadata
            self.api = api
            self.httpRequest = httpRequest
            self.httpResponse = httpResponse
            self.actor = actor
            self.srcEndpoint = srcEndpoint
            self.resources = resources
            self.unmapped = unmapped
        }
    }
}

extension LangSmith.OCSFApiActivity.ClassName {
    public var description: String { rawValue }
}

extension LangSmith.OCSFApiActivity.CategoryName {
    public var description: String { rawValue }
}

extension LangSmith.OCSFApiActivity {
    public enum ClassName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiActivity = "API Activity"
    }
}

extension LangSmith.OCSFApiActivity {
    public enum CategoryName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationActivity = "Application Activity"
    }
}
