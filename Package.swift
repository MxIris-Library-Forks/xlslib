// swift-tools-version: 6.2
import PackageDescription

let haveDefines: [String] = [
    "HAVE_STDINT_H",
    "HAVE_INTTYPES_H",
    "HAVE_SYS_TYPES_H",
    "HAVE_SYS_STAT_H",
    "HAVE_ICONV",
    "HAVE_SNPRINTF",
    "HAVE_VSNPRINTF",
    "HAVE_STRCASECMP",
    "HAVE_MEMCHR",
    "HAVE_MEMMOVE",
    "HAVE_MEMSET",
    "HAVE_STRCMP",
    "HAVE_STRCHR",
    "HAVE_STDBOOL_H",
    "HAVE_PRAGMA_PACK",
    "HAVE_PRAGMA_PACK_PUSH_POP",
    "HAVE_LONG_LONG_INT",
    "HAVE__BOOL",
]

let package = Package(
    name: "swift-xlslib",
    products: [
        .library(name: "Cxlslib", targets: ["Cxlslib"]),
        .library(name: "XLSWriter", targets: ["XLSWriter"]),
    ],
    targets: [
        .target(
            name: "Cxlslib",
            path: "Sources/Cxlslib",
            sources: ["src/"],
            publicHeadersPath: "include",
            cSettings: haveDefines.map { .define($0) } + [
                .headerSearchPath("src"),
                .headerSearchPath("src/common"),
            ],
            cxxSettings: haveDefines.map { .define($0) } + [
                .headerSearchPath("src"),
                .headerSearchPath("src/common"),
            ],
            linkerSettings: [
                .linkedLibrary("iconv", .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS])),
            ]
        ),
        .target(
            name: "XLSWriter",
            dependencies: ["Cxlslib"]
        ),
        .testTarget(
            name: "XLSWriterTests",
            dependencies: ["XLSWriter"]
        ),
    ],
    cxxLanguageStandard: .cxx11
)
