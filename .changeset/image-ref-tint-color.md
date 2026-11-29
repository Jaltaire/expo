---
'expo-image': patch
---

Fix an image ref source ignoring `tintColor` on iOS when the ref arrives in the same update as `tintColor`, or when `tintColor` changes later. The image was drawn untinted until the view was remounted.
