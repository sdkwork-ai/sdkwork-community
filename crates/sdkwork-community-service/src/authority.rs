//! Authorization authority for circle-scoped management operations.

/// Identifies what authorizes a circle-scoped management operation.
///
/// The community service is shared by two HTTP surfaces that authorize
/// differently. The end-user App API authorizes through circle membership,
/// while the platform Backend API authorizes through the IAM permission
/// declared on the route (`community.categories.manage`, `community.groups.write`,
/// `community.tiers.write`, ...). Passing the authority explicitly keeps each
/// surface from inheriting the other surface's rule: a platform operator is not
/// a circle member, and a circle owner is not automatically a platform operator.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CircleManagementAuthority {
    /// End-user App surface: the caller must be an `owner`/`admin` member of
    /// the circle.
    Member,
    /// Platform Backend surface: the route already enforced a platform
    /// permission on the authenticated caller. Tenant scoping still comes from
    /// the verified credential, so a caller cannot reach another tenant.
    PlatformOperator,
}
