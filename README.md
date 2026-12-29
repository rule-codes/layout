# layout

Use this package to describe how content is arranged, as plain values that a renderer later measures and places: a one-axis run (Layout.Stack), wrapping lines (Layout.Flow), rows and columns (Layout.Grid, or Layout.Grid.Lazy when the column count follows from the available width), the vertical metrics of a line of text...

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/layout", branch: "main")`
- `.product(name: "Layout", package: "layout")`
- `.product(name: "Layout Standard Library Integration", package: "layout")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Layout` (library)
- `Layout Standard Library Integration` (library)

## Traits

- `Boundary`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Layout

- `Direction.Horizontal.Alignment` (enum)
- `Direction.Horizontal.Alignment.Side` (enum)
- `Direction.Vertical.Alignment` (enum)
- `Direction.Vertical.Alignment.Side` (enum)
- `Direction.Vertical.Baseline` (enum)
- `Layout` (enum)
- `Layout.Alignment` (typealias)
- `Layout.Corner` (typealias)
- `Layout.Cross` (typealias)
- `Layout.Direction` (typealias)
- `Layout.Distribution` (typealias)
- `Layout.Flow` (struct)
- `Layout.Flow.Gaps` (struct)
- `Layout.Flow.Line` (struct)
- `Layout.Flow.Map` (struct)
- `Layout.Grid` (struct)
- `Layout.Grid.Gaps` (struct)
- `Layout.Grid.Lazy` (struct)
- `Layout.Grid.Lazy.Columns` (enum)
- `Layout.Grid.Lazy.Map` (struct)
- `Layout.Grid.Map` (struct)
- `Layout.Height` (typealias)
- `Layout.Line` (enum)
- `Layout.Line.Box` (struct)
- `Layout.Size` (typealias)
- `Layout.Spacing` (typealias)
- `Layout.Stack` (struct)
- `Layout.Stack.Map` (struct)
- `Layout.Width` (typealias)
