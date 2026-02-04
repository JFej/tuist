import Path
import TuistSupport

struct PackagePluginUsage: Hashable {
    let name: String
    let package: String?
}

struct PackageInfoPluginUsageStore {
    static let shared = PackageInfoPluginUsageStore()

    private let store = ThreadSafe<[AbsolutePath: [String: [PackagePluginUsage]]]>([:])

    func setPluginUsages(
        _ usages: [String: [PackagePluginUsage]],
        for packagePath: AbsolutePath
    ) {
        store.mutate { $0[packagePath] = usages }
    }

    func pluginUsages(for packagePath: AbsolutePath, targetName: String) -> [PackagePluginUsage] {
        store.value[packagePath]?[targetName] ?? []
    }

    func removePluginUsages(for packagePath: AbsolutePath) {
        store.mutate { $0[packagePath] = nil }
    }
}
