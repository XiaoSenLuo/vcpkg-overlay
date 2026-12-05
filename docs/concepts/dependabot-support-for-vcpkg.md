---
title: Dependabot support for vcpkg | Microsoft Learn
description: This article describes how to use GitHub Dependabot to automatically update vcpkg dependencies in your projects.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/concepts/dependabot
updated_at: 2025-08-12T22:20:00.0000000Z
platformId: c784a433-df8d-1775-1642-abc1527dffc9
---

# Dependabot support for vcpkg

[Dependabot](https://docs.github.com/code-security/dependabot) is GitHub's automated dependency management service that helps keep your project dependencies up-to-date by automatically creating pull requests when new versions are available. Starting in 2025, Dependabot added support for [vcpkg](https://vcpkg.io).

## How Dependabot works with vcpkg

When you enable Dependabot for your vcpkg projects, it monitors your [`vcpkg.json` manifest files](manifest-mode) and automatically creates pull requests to update the `builtin-baseline` commit hash. This ensures your C/C++ dependencies stay current with the latest versions available in the [vcpkg port repository](https://github.com/Microsoft/vcpkg).

## Setting up Dependabot for vcpkg

To enable Dependabot version updates for your vcpkg project:

1. Create or update your `.github/dependabot.yml` file in your repository's default branch:

```yaml
version: 2
updates:
  - package-ecosystem: "vcpkg"
    directory: "/" # Location of your vcpkg.json file
    schedule:
      interval: "weekly"
```

1. Customize the configuration based on your project needs:

```yaml
version: 2
updates:
  - package-ecosystem: "vcpkg"
    directory: "/"
    schedule:
      interval: "weekly"
      day: "monday"
      time: "09:00"
      timezone: "America/New_York"
    labels:
      - "dependencies"
      - "vcpkg"
    commit-message:
      prefix: "deps"
```

## Configuration options

Dependabot for vcpkg supports all standard Dependabot configuration options. The key vcpkg-specific requirements are:

- `package-ecosystem` must be set to `"vcpkg"`.
- `directory` should point to the location of your `vcpkg.json` file.

For comprehensive configuration options see the [Dependabot options reference](https://docs.github.com/code-security/dependabot/working-with-dependabot/dependabot-options-reference).

### vcpkg-specific considerations

- **Test thoroughly**: Baseline updates can introduce breaking changes from dependencies. Always test your build after applying updates.
- **Monitor vcpkg announcements**: Watch the [vcpkg repository](https://github.com/Microsoft/vcpkg) for announcements about breaking changes or important updates.
- **Consider version pinning**: If you need some ports to stay on the same version as you move the rest forward with the baseline, consider [overriding](../users/versioning#overrides) their versions in your `vcpkg.json`.

### vcpkg-specific issues

**Dependabot not creating pull requests:**

- Ensure your repository has a valid `vcpkg.json` with a `builtin-baseline` field.
- Verify the `directory` path in your configuration points to the correct location.

**Build failures after baseline updates:**

- Baseline updates may introduce breaking changes from dependencies.
- Review the vcpkg port changes included in the baseline update.
- Consider pinning specific dependency versions in your `vcpkg.json` if needed.

## Learn more

- [Dependabot version updates documentation](https://docs.github.com/code-security/dependabot/dependabot-version-updates)
- [Dependabot configuration options reference](https://docs.github.com/code-security/dependabot/working-with-dependabot/dependabot-options-reference)
- [vcpkg manifest mode documentation](manifest-mode)
- [vcpkg versioning concepts](../users/versioning.concepts)
