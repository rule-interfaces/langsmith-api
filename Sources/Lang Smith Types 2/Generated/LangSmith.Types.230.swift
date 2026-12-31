public import Coder
public import Decimal
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxUsageDaily: Hashable, Sendable, JSON.Coded {
        public var isOther: Bool
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var memoryGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var resourceType: LangSmith.SandboxesSandboxUsageDaily.ResourceType?
        public var storageGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var vcpuHours: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            isOther: Bool,
            periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            memoryGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            resourceType: LangSmith.SandboxesSandboxUsageDaily.ResourceType? = nil,
            storageGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            vcpuHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.isOther = isOther
            self.periodStart = periodStart
            self.memoryGibHours = memoryGibHours
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.storageGibHours = storageGibHours
            self.vcpuHours = vcpuHours
        }
    }
}

extension LangSmith.SandboxesSandboxUsageDaily.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SANDBOX": .sandbox
            case "SNAPSHOT": .snapshot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sandbox: "SANDBOX"
        case .snapshot: "SNAPSHOT"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesSandboxUsageDaily {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sandbox
        case snapshot
        case other(String)
    }
}
