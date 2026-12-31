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
    public struct SandboxesSandboxUsageCost: Hashable, Sendable, JSON.Coded {
        public var lcu: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var lsu: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resourceType: LangSmith.SandboxesSandboxUsageCost.ResourceType
        public var computeStandardUnits: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var memoryGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var storageGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var storageStandardUnits: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var vcpuHours: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            lcu: Coder::Coder.Text<Decimal::Decimal.Format128>,
            lsu: Coder::Coder.Text<Decimal::Decimal.Format128>,
            periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resourceType: LangSmith.SandboxesSandboxUsageCost.ResourceType,
            computeStandardUnits: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            memoryGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            storageGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            storageStandardUnits: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            vcpuHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.lcu = lcu
            self.lsu = lsu
            self.periodStart = periodStart
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.computeStandardUnits = computeStandardUnits
            self.memoryGibHours = memoryGibHours
            self.storageGibHours = storageGibHours
            self.storageStandardUnits = storageStandardUnits
            self.vcpuHours = vcpuHours
        }
    }
}

extension LangSmith.SandboxesSandboxUsageCost.ResourceType {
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

extension LangSmith.SandboxesSandboxUsageCost {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sandbox
        case snapshot
        case other(String)
    }
}
