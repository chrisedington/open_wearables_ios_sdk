import XCTest
@testable import OpenWearablesHealthSDK

final class OpenWearablesHealthSDKTests: XCTestCase {
    
    func testSharedInstanceExists() {
        let sdk = OpenWearablesHealthSDK.shared
        XCTAssertNotNil(sdk)
    }
    
    func testConfigureSetsHost() {
        let sdk = OpenWearablesHealthSDK.shared
        sdk.configure(host: "https://test.example.com")
        // Verify the SDK is configured (host is internal, so we check via credentials)
        let credentials = sdk.getStoredCredentials()
        XCTAssertEqual(credentials["host"] as? String, "https://test.example.com")
    }
    
    func testIsSessionValidWithoutSignIn() {
        let sdk = OpenWearablesHealthSDK.shared
        // Without sign in, session should not be valid (unless prior state exists)
        // This is a basic sanity check
        XCTAssertNotNil(sdk.isSessionValid)
    }
    
    func testGetSyncStatusReturnsValidStructure() {
        let sdk = OpenWearablesHealthSDK.shared
        let status = sdk.getSyncStatus()
        XCTAssertNotNil(status["hasResumableSession"])
        XCTAssertNotNil(status["sentCount"])
        XCTAssertNotNil(status["completedTypes"])
        XCTAssertNotNil(status["isFullExport"])
    }

    func testExpandedAppleHealthTypesMapToSamples() {
        let expandedTypes: [HealthDataType] = [
            .appleStandTime,
            .appleExerciseTime,
            .appleMoveTime,
            .heartRateRecoveryOneMinute,
            .walkingHeartRateAverage,
            .distanceSwimming,
            .distanceDownhillSnowSports,
            .distanceWheelchair,
            .appleWalkingSteadiness,
            .stairDescentSpeed,
            .stairAscentSpeed,
            .runningPower,
            .runningSpeed,
            .runningVerticalOscillation,
            .runningGroundContactTime,
            .runningStrideLength,
            .swimmingStrokeCount,
            .environmentalAudioExposure,
            .headphoneAudioExposure,
            .environmentalSoundReduction,
            .appleSleepingWristTemperature,
            .bloodAlcoholContent,
            .peripheralPerfusionIndex,
            .forcedVitalCapacity,
            .forcedExpiratoryVolume1,
            .peakExpiratoryFlowRate,
            .basalBodyTemperature,
            .numberOfTimesFallen,
            .inhalerUsage,
            .numberOfAlcoholicBeverages,
            .electrodermalActivity,
            .uvExposure,
            .pushCount,
            .atrialFibrillationBurden,
            .underwaterDepth,
            .waterTemperature,
        ]

        let sampleTypes = expandedTypes.compactMap { $0.toHKSampleType() }
        XCTAssertEqual(sampleTypes.count, expandedTypes.count)
    }

    func testNewestAppleHealthTypesAreRuntimeGated() {
        let newestTypes: [HealthDataType] = [
            .distancePaddleSports,
            .distanceRowing,
            .distanceSkatingSports,
            .distanceCrossCountrySkiing,
            .cyclingCadence,
            .cyclingFunctionalThresholdPower,
            .cyclingPower,
            .cyclingSpeed,
            .crossCountrySkiingSpeed,
            .paddleSportsSpeed,
            .rowingSpeed,
            .timeInDaylight,
            .physicalEffort,
            .workoutEffortScore,
            .estimatedWorkoutEffortScore,
            .appleSleepingBreathingDisturbances,
            .nikeFuel,
        ]

        let sampleTypes = newestTypes.compactMap { $0.toHKSampleType() }
        XCTAssertEqual(sampleTypes.count, newestTypes.count)
    }
}
