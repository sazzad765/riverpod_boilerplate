// ----------------------------------------------------------------------------
// AppEnvironment
// ----------------------------------------------------------------------------
// This enum defines all available server environments.
//
// ⚠ When adding a NEW environment:
//    1. Add the new enum value below (e.g., liveV2, staging, dev)
//    2. Update inside EnvironmentManager (set baseURL, imageURL, etc.)
//    3. Update RoleMenuConfig to add menu mappings for this environment
//    4. (Optional) Update any config that depends on environment
//
// Example: enum AppEnvironment { test, liveV1, liveV2, staging }
// ----------------------------------------------------------------------------

enum AppEnvironment { test, liveV1 }
