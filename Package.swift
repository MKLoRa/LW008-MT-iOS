// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKLoRaWAN-MT",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "MKLoRaWAN-MTSDK", targets: ["MKLoRaWAN-MTSDK"]),
        .library(name: "MKLoRaWAN-MT", targets: ["MKLoRaWAN-MT"]),
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.19"),
        .package(url: "https://github.com/ccgus/fmdb.git", from: "2.7.0"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.17"),
        .package(url: "git@120.27.8.241:MokoTest/MKIoTDM_iOS.git", from: "0.1.9"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKFilterPagesModule.git", from: "0.0.19"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/LoRaCommonModule.git", from: "0.1.28"),
    ],
    targets: [
        .target(
            name: "MKLoRaWAN-MTSDK",
            dependencies: ["MKBaseBleModule"],
            path: "MKLoRaWAN-MT/Classes/SDK",
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("CoreBluetooth")]
        ),
        .target(
            name: "MKLoRaWAN-MT",
            dependencies: [
                "MKLoRaWAN-MTSDK",
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                .product(name: "FMDB", package: "fmdb"),
                .product(name: "MKIotDMApp", package: "mkiotdm_ios"),
                "MKFilterPagesModule",
                .product(name: "MKLoRaCommonModule", package: "LoRaCommonModule"),
            ],
            path: "MKLoRaWAN-MT",
            exclude: ["Classes/SDK"],
            sources: ["Classes"],
            resources: [.process("Assets")],
            cSettings: [
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/ConnectModule"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/Functions/ActiveStatePage/Controller"),
                .headerSearchPath("Classes/Functions/ActiveStatePage/Model"),
                .headerSearchPath("Classes/Functions/AuxiliaryPage/Controller"),
                .headerSearchPath("Classes/Functions/AuxiliaryPage/Model"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Controller"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Model"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/View"),
                .headerSearchPath("Classes/Functions/BleFixPageModel"),

                .headerSearchPath("Classes/Functions/BleSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/BleSettingsPage/View"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Model"),
                .headerSearchPath("Classes/Functions/DeviceModePage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceModePage/Model"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Model"),
                .headerSearchPath("Classes/Functions/GeneralPage/Controller"),
                .headerSearchPath("Classes/Functions/GeneralPage/Model"),
                .headerSearchPath("Classes/Functions/IndicatorSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/IndicatorSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/LCGpsFixPage/Controller"),
                .headerSearchPath("Classes/Functions/LCGpsFixPage/Model"),
                .headerSearchPath("Classes/Functions/LRGpsFixPage/Controller"),
                .headerSearchPath("Classes/Functions/LRGpsFixPage/Model"),
                .headerSearchPath("Classes/Functions/LRGpsFixPage/View"),
                .headerSearchPath("Classes/Functions/LoRaPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaPage/Model"),
                .headerSearchPath("Classes/Functions/PositionPage/Controller"),
                .headerSearchPath("Classes/Functions/PositionPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/SelftestPage/Controller"),
                .headerSearchPath("Classes/Functions/SelftestPage/Model"),
                .headerSearchPath("Classes/Functions/SelftestPage/View"),
                .headerSearchPath("Classes/Functions/SynDataPage/Controller"),
                .headerSearchPath("Classes/Functions/SynDataPage/View"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
                .headerSearchPath("Classes/Functions/WifiFixPage/Controller"),
                .headerSearchPath("Classes/Functions/WifiFixPage/Model"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Controller"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Model"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Protocol"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
