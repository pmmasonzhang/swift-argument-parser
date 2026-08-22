//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift Argument Parser open source project
//
// Copyright (c) 2024-2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
//
//===----------------------------------------------------------------------===//

import ArgumentParserTestHelpers
import Testing

@Suite struct GenerateManualTests {
  #if os(macOS)
  @Test func testCountLinesSinglePageManual() throws {
    guard #available(macOS 12, *) else { return }
    try expectGenerateManual(multiPage: false, command: "count-lines")
  }

  @Test func testCountLinesMultiPageManual() throws {
    guard #available(macOS 12, *) else { return }
    try expectGenerateManual(multiPage: true, command: "count-lines")
  }
  #endif

  @Test func testColorSinglePageManual() throws {
    try expectGenerateManual(multiPage: false, command: "color")
  }

  @Test func testColorMultiPageManual() throws {
    try expectGenerateManual(multiPage: true, command: "color")
  }

  @Test func testMathSinglePageManual() throws {
    try expectGenerateManual(multiPage: false, command: "math")
  }

  @Test func testMathMultiPageManual() throws {
    try expectGenerateManual(multiPage: true, command: "math")
  }

  @Test func testRepeatSinglePageManual() throws {
    try expectGenerateManual(multiPage: false, command: "repeat")
  }

  @Test func testRepeatMultiPageManual() throws {
    try expectGenerateManual(multiPage: true, command: "repeat")
  }

  @Test func testRollSinglePageManual() throws {
    try expectGenerateManual(multiPage: false, command: "roll")
  }

  @Test func testRollMultiPageManual() throws {
    try expectGenerateManual(multiPage: true, command: "roll")
  }

  @Test func testDefaultAsFlagSinglePageManual() throws {
    try expectGenerateManual(multiPage: false, command: "default-as-flag")
  }

  @Test func testDefaultAsFlagMultiPageManual() throws {
    try expectGenerateManual(multiPage: true, command: "default-as-flag")
  }
}
