# SwanSuite workspace

Open `SwanSuite.xcworkspace` in Xcode. The shared schemes provide Build and Test
actions for each local Swift package. SwanCore also has regular and performance
test plans.

After cloning this repository, clone the package repositories into its root:

```sh
for package in SwanCore SwanDevice SwanKeychain SwanList SwanTree; do
    git clone "git@github.com:SwanSuite/${package}.git"
done
```

Place a copy of `SwanListIndex` next to the other packages when it is available
to you. Its workspace entry requires that local checkout.

Each package keeps its own history and access permissions.
