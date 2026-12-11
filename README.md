# SwanSuite workspace

Open `SwanSuite.xcworkspace` in Xcode and select the automatically generated
scheme for the local Swift package you want to build. Run tests against the
package directly. Use `swift test --package-path SwanCore` for SwanCore, or run
`xcodebuild -scheme SwanUIKit -destination 'platform=iOS Simulator,name=iPhone 17 Pro' test`
from the `SwanUIKit` directory for its simulator tests.

After cloning this repository, clone the package repositories into its root:

```sh
for package in SwanCore SwanDevice SwanKeychain SwanList SwanTree; do
    git clone "git@github.com:SwanSuite/${package}.git"
done
```

Place a copy of `SwanListIndex` next to the other packages when it is available
to you. Its workspace entry requires that local checkout.

Each package keeps its own history and access permissions.
