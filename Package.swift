// swift-tools-version:6.2
import PackageDescription

let package = Package(
    name: "libsmb2",
    platforms: [
        .macOS(.v26),
        .iOS(.v26),
        .tvOS(.v26),
        .visionOS(.v26),
    ],
    products: [
        // Dynamic, so that an app can ship the library as a framework of its own.
        .library(name: "libsmb2", type: .dynamic, targets: ["libsmb2", "libsmb2Link"]),
    ],
    targets: [
        // No code. It makes Xcode link the library with the Swift driver.
        .target(name: "libsmb2Link", dependencies: ["libsmb2"], path: "swift"),
        // Imported as SMB2, the module in include/module.modulemap.
        .target(
            name: "libsmb2",
            path: ".",
            exclude: [
                "lib/CMakeLists.txt",
                "lib/Makefile.AMIGA",
                "lib/Makefile.AMIGA_AROS",
                "lib/Makefile.AMIGA_OS3",
                "lib/Makefile.PS3_PPU",
                "lib/Makefile.am",
                "lib/dreamcast",
                "lib/libsmb2.syms",
                "lib/ps2",
                "lib/sources.cmake",
            ],
            sources: ["lib"],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include/apple"),
                .headerSearchPath("include/smb2"),
                .define("_U_", to: "__attribute__((unused))"),
                .define("HAVE_CONFIG_H", to: "1"),
            ]
        ),
    ]
)
