---
'expo-image': patch
---

Fix an image ref source ignoring `contentFit` on iOS when the ref arrives in the same update as `contentFit`, or when `contentFit` changes later. The image was drawn with the default `cover` fit until the view was remounted.
