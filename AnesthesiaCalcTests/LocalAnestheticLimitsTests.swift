// LocalAnestheticLimitsTests.swift
// Unit tests for local anesthetic max-dose ceilings and lipid rescue dosing.
//
// The project has no unit-test target yet. To run these: Xcode > File > New > Target >
// Unit Testing Bundle (name it AnesthesiaCalcTests, target AnesthesiaCalc), add this file
// to it, then Product > Test (⌘U).

import XCTest
@testable import AnesthesiaCalc

final class LocalAnestheticLimitsTests: XCTestCase {

    typealias L = LocalAnestheticLimits

    // Weight-based below the ceiling
    func testSeventyKgAdult() {
        XCTAssertEqual(L.lidocainePlain.maxMg(weightKg: 60), 270, accuracy: 0.01)
        XCTAssertEqual(L.lidocaineEpi.maxMg(weightKg: 70), 490, accuracy: 0.01)
        XCTAssertEqual(L.ropivacaine.maxMg(weightKg: 70), 210, accuracy: 0.01)
        XCTAssertEqual(L.mepivacaine.maxMg(weightKg: 70), 350, accuracy: 0.01)
        XCTAssertEqual(L.chloroprocainePlain.maxMg(weightKg: 70), 770, accuracy: 0.01)
        XCTAssertEqual(L.chloroprocaineEpi.maxMg(weightKg: 70), 980, accuracy: 0.01)
        XCTAssertEqual(L.cocaineTopical.maxMg(weightKg: 50), 150, accuracy: 0.01)
    }

    // The bug: 120 kg used to show 540 mg plain lidocaine
    func testHeavyPatientHitsCeilings() {
        let w = 120.0
        XCTAssertEqual(L.lidocainePlain.maxMg(weightKg: w), 300)
        XCTAssertEqual(L.lidocaineEpi.maxMg(weightKg: w), 500)
        XCTAssertEqual(L.bupivacainePlain.maxMg(weightKg: w), 175)
        XCTAssertEqual(L.bupivacaineEpi.maxMg(weightKg: w), 225)
        XCTAssertEqual(L.ropivacaine.maxMg(weightKg: w), 250)
        XCTAssertEqual(L.mepivacaine.maxMg(weightKg: w), 400)
        XCTAssertEqual(L.chloroprocainePlain.maxMg(weightKg: w), 800)
        XCTAssertEqual(L.chloroprocaineEpi.maxMg(weightKg: w), 1000)
        XCTAssertEqual(L.cocaineTopical.maxMg(weightKg: w), 160)
        for lim in L.all where lim.mgPerKg != nil { XCTAssertTrue(lim.isCapped(weightKg: w), lim.name) }
    }

    // Bupivacaine follows the label as written: flat 175/225 mg at any adult weight, no mg/kg cap
    func testBupivacaineFlatLabelMax() {
        XCTAssertNil(L.bupivacainePlain.mgPerKg)
        for w in [45.0, 70.0, 120.0] {
            XCTAssertEqual(L.bupivacainePlain.maxMg(weightKg: w, ageYears: 40), 175)
            XCTAssertEqual(L.bupivacaineEpi.maxMg(weightKg: w, ageYears: 40), 225)
            XCTAssertFalse(L.bupivacainePlain.isCapped(weightKg: w))
        }
        XCTAssertTrue(L.bupivacainePlain.isNotRecommended(ageYears: 11))
        XCTAssertFalse(L.bupivacainePlain.isNotRecommended(ageYears: 12))
        XCTAssertFalse(L.bupivacainePlain.isNotRecommended(ageYears: nil))
        XCTAssertFalse(L.ropivacaine.isNotRecommended(ageYears: 5))
    }

    // Chloroprocaine was 4.5 mg/kg
    func testChloroprocaineUsesLabelValue() {
        XCTAssertEqual(L.chloroprocainePlain.mgPerKg ?? 0, 11)
        XCTAssertEqual(L.chloroprocainePlain.maxMg(weightKg: 50), 550, accuracy: 0.01)
    }

    func testNoMaxExceedsItsCeilingAtAnyWeight() {
        for lim in L.all {
            for w in stride(from: 0.0, through: 300.0, by: 0.5) {
                XCTAssertLessThanOrEqual(lim.maxMg(weightKg: w), lim.ceilingMg, lim.name)
            }
        }
    }

    // Infants <6 months: amides × 0.7; esters unchanged
    func testInfantReduction() {
        XCTAssertEqual(L.ropivacaine.maxMg(weightKg: 5, ageYears: 0.25), 10.5, accuracy: 0.01)
        XCTAssertEqual(L.lidocainePlain.maxMg(weightKg: 5, ageYears: 0.25), 15.75, accuracy: 0.01)
        XCTAssertEqual(L.ropivacaine.maxMg(weightKg: 5, ageYears: 0.5), 15, accuracy: 0.01)
        XCTAssertEqual(L.chloroprocainePlain.maxMg(weightKg: 5, ageYears: 0.25), 55, accuracy: 0.01)
    }

    func testLipidRescue() {
        let small = LipidRescue(weightKg: 50)
        XCTAssertFalse(small.isFixedDose)
        XCTAssertEqual(small.bolusML, 75, accuracy: 0.01)
        XCTAssertEqual(small.infusionMLPerMin, 12.5, accuracy: 0.01)
        XCTAssertEqual(small.maxTotalML, 600, accuracy: 0.01)

        let large = LipidRescue(weightKg: 120)
        XCTAssertTrue(large.isFixedDose)
        XCTAssertEqual(large.bolusML, 100)     // was 180 mL (1.5 mL/kg × 120)
        XCTAssertEqual(large.maxTotalML, 1440, accuracy: 0.01)
    }
}
