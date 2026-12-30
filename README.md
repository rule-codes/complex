# complex

Use this package when you need complex numbers over a binary floating-point scalar with IEEE-careful arithmetic and principal-branch elementary functions.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/complex", branch: "main")`
- `.product(name: "Complex", package: "complex")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Complex` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Complex

- `Complex` (enum)
- `Complex.Imaginary` (struct)
- `Complex.Imaginary.Equals` (struct)
- `Complex.Number` (struct)
- `Complex.Number.Equals` (struct)
- `Complex.Number.Equals.Componentwise` (struct)
- `Complex.Number.Magnitude` (struct)
- `Complex.Number.Math` (struct)
- `Complex.Number.Math.Cos` (struct)
- `Complex.Number.Math.Cos.Minus` (struct)
- `Complex.Number.Math.Exp` (struct)
- `Complex.Number.Math.Exp.Minus` (struct)
- `Complex.Number.Math.Log` (struct)
- `Complex.Number.Math.Log.One` (struct)
- `Complex.Number.Math.Pow` (struct)
- `Complex.Number.Modulus` (enum)
- `Complex.Number.Modulus.Value` (typealias)
- `Complex.Number.Operation` (struct)
- `Complex.Number.Polar` (struct)
- `Complex.Real` (struct)
- `Complex.Real.Equals` (struct)
