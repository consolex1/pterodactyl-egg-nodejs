<div align="center">

# Node.js Universal Egg

### The Official Recommended Node.js Egg by https://consolex1.com

A universal, lightweight, optimized and regularly maintained Node.js egg for Pterodactyl.

[![Node.js](https://img.shields.io/badge/Node.js-Universal-339933?logo=node.js&logoColor=white)](<https://nodejs.org/>) [![Pterodactyl](https://img.shields.io/badge/Pterodactyl-Compatible-10539F)](<https://pterodactyl.io/>) ![Docker](https://img.shields.io/badge/Docker-GHCR-2496ED?logo=docker&logoColor=white) ![Maintained](https://img.shields.io/badge/Maintained-Regularly-brightgreen) ![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)

**Developed and maintained with ❤️ by <a href="https://me.consolex1.com/" title="consolex1 Developer Profile">consolex1</a>**

<br>

<a href="https://consolex1.com/" title="Discover consolex1 Free Hosting">🌐 Official Website</a> · <a href="https://me.consolex1.com/" title="Visit the Developer Profile">👤 Developer Profile</a> · <a href="https://github.com/consolex1/pterodactyl-egg-nodejs">📦 GitHub Repository</a>

</div>

---

## 📖 About

The **Node.js Universal Egg** is a custom Pterodactyl egg designed to make deploying, hosting and managing Node.js applications easier.

It provides an optimized installation process with automatic package manager detection, support for multiple Node.js versions, and compatibility with npm, pnpm and Yarn.

Whether you're running a Discord bot, an API, a website, a backend service or any other Node.js application, this egg provides a simple, flexible and reliable environment.

This egg is also the **officially recommended Node.js egg by <a href="https://consolex1.com/" title="consolex1 - Free Node.js Hosting">consolex1</a>**, a French free hosting provider offering accessible hosting solutions for developers and enthusiasts.

## ⭐ Officially Recommended by consolex1

This Node.js Universal Egg is the **officially recommended Node.js egg for <a href="https://consolex1.com/" title="consolex1 Free Hosting">consolex1</a>**.

<a href="https://consolex1.com/">consolex1</a> is an independent French free hosting project providing hosting solutions for Node.js applications, Python services, Discord bots and web projects.

This egg is part of the consolex1 hosting ecosystem and is regularly maintained to ensure compatibility, reliability and access to updated Node.js environments.

### 🔄 Regular Updates & Maintenance

Unlike abandoned or outdated Pterodactyl eggs, this project receives regular maintenance and improvements.

Our maintenance priorities include:

- Keeping supported Node.js versions up to date.
- Updating Docker images and dependencies.
- Improving npm, pnpm and Yarn compatibility.
- Fixing bugs and installation issues.
- Improving performance and overall reliability.
- Maintaining compatibility with the consolex1 hosting infrastructure.
- Adding improvements and new features when necessary.

**Choosing this egg means choosing the same Node.js environment recommended by consolex1.**

Whether you manage your own Pterodactyl infrastructure or use <a href="https://consolex1.com/" title="Free Node.js Hosting by consolex1">consolex1 free Node.js hosting</a>, this egg provides a convenient and regularly maintained solution for deploying Node.js applications.

## ✨ Features

- **Universal Node.js Support** – Run different types of Node.js applications.
- **Multiple Node.js Versions** – Choose between Node.js 14, 16, 18, 20, 22, 24, 26 and 27.
- **Automatic Package Manager Detection** – Automatically detects npm, pnpm or Yarn.
- **Lockfile Support** – Uses the appropriate installation method depending on your lockfile.
- **Corepack Integration** – Supports specific pnpm and Yarn versions through `package.json`.
- **Optimized Installation** – Automatically installs dependencies during the installation process.
- **Native Dependency Rebuilding** – Automatically rebuilds pnpm dependencies when necessary.
- **Docker-Based** – Uses custom Docker images hosted on GitHub Container Registry.
- **Regularly Maintained** – Updated to provide a reliable and consistent Node.js environment.
- **consolex1 Recommended** – The official recommended Node.js egg for the consolex1 hosting ecosystem.

## 📦 Docker Images

All Docker images are publicly available through GitHub Container Registry (GHCR).

| Node.js Version | Docker Image |
| --- | --- |
| Node.js 27 | `ghcr.io/consolex1/pterodactyl-egg-nodejs:27` |
| Node.js 26 | `ghcr.io/consolex1/pterodactyl-egg-nodejs:26` |
| Node.js 24 | `ghcr.io/consolex1/pterodactyl-egg-nodejs:24` |
| Node.js 22 | `ghcr.io/consolex1/pterodactyl-egg-nodejs:22` |
| Node.js 20 | `ghcr.io/consolex1/pterodactyl-egg-nodejs:20` |
| Node.js 18 | `ghcr.io/consolex1/pterodactyl-egg-nodejs:18` |
| Node.js 16 | `ghcr.io/consolex1/pterodactyl-egg-nodejs:16` |
| Node.js 14 | `ghcr.io/consolex1/pterodactyl-egg-nodejs:14` |

**Container Registry:**

<a href="https://github.com/consolex1/pterodactyl-egg-nodejs/pkgs/container/pterodactyl-egg-nodejs">Browse all available Node.js Docker images on GitHub Container Registry</a>.

## ⚙️ Package Manager Detection

The egg automatically detects which package manager your project uses.

Detection priority:

1. `packageManager` field in `package.json` (pnpm or Yarn).
2. `pnpm-lock.yaml` → pnpm.
3. `yarn.lock` → Yarn.
4. `package-lock.json` or `npm-shrinkwrap.json` → npm.
5. npm is used as the default fallback.

### Supported Package Managers

| Package Manager | Installation Command |
| --- | --- |
| npm | `npm ci` / `npm install` |
| pnpm | `pnpm install` |
| Yarn Classic | `yarn install` |
| Yarn Berry | `yarn install --immutable` |

The egg also supports specifying package manager versions directly in your `package.json`.

Example:

```json
{
  "name": "my-nodejs-app",
  "version": "1.0.0",
  "packageManager": "pnpm@10.0.0"
}
```

## 🚀 Installation

### 1\. Download the Egg

Download the latest `egg-nodejs-universal.json` file from this repository.

### 2\. Import into Pterodactyl

1. Open your Pterodactyl administration panel.
2. Navigate to **Nests**.
3. Select the Nest where you want to install the egg.
4. Open the **Import Egg** option.
5. Upload `egg-nodejs-universal.json`.
6. Save your changes.

### 3\. Create a Server

Create a new server using the imported **Node.js Universal** egg.

Select the Node.js Docker image that matches your application's requirements.

Your server is now ready\!

## 🔧 Configuration

The egg provides two configurable startup variables.

| Variable | Default Value | Description |
| --- | --- | --- |
| `STARTUP_CMD` | `npm install` | Main command executed when starting the application. |
| `SECOND_CMD` | `node .` | Optional additional command appended to the startup command. |

The final startup command follows this structure:

```bash
{{STARTUP_CMD}} && {{SECOND_CMD}}
```

You can customize these variables according to your application's requirements.

For example, to launch an application using a custom entry point:

```bash
STARTUP_CMD=npm install
SECOND_CMD=node src/index.js
```

## 📁 Repository Structure

```text
pterodactyl-egg-nodejs/
├── docker/
│   └── node/
├── egg-nodejs-universal.json
├── build.ps1
└── LICENSE
```

## 🐳 Docker Images & Container Registry

The Docker images are maintained separately from the egg configuration and published to GitHub Container Registry.

The images are designed to provide consistent Node.js environments for Pterodactyl servers.

You can browse the source code, build configuration and available images directly through the official repository.

- <a href="https://github.com/consolex1/pterodactyl-egg-nodejs">Node.js Universal Egg Repository</a>
- <a href="https://github.com/consolex1/pterodactyl-egg-nodejs/pkgs/container/pterodactyl-egg-nodejs">Node.js Docker Images (GHCR)</a>

## 🌐 About consolex1 — Free Hosting in France

<a href="https://consolex1.com/" title="consolex1 - Free Hosting Provider in France">consolex1</a> is an independent French hosting project providing accessible and free hosting solutions for developers, beginners and enthusiasts.

Based in Paris, France, with infrastructure hosted at the Equinix PA5 datacenter, <a href="https://consolex1.com/" title="Free Node.js and Python Hosting">consolex1</a> makes it easier to deploy and manage applications without having to manage an entire VPS infrastructure.

The goal of <a href="https://consolex1.com/">consolex1</a> is simple: make hosting more accessible and allow everyone to learn, experiment and deploy their projects.

### 🚀 What Does consolex1 Offer?

- **Free Node.js Hosting** – Deploy Node.js applications, APIs and backend services.
- **Free Python Hosting** – Run Python applications, scripts and services.
- **Discord Bot Hosting** – Host and manage lightweight Discord bots.
- **Pterodactyl Panel** – Manage applications through an intuitive hosting interface.
- **French Hosting Infrastructure** – Hosting infrastructure located in Paris, France.
- **Developer-Friendly Environment** – Focus on your projects instead of infrastructure management.

The free hosting offering is designed for small projects, experimentation and learning.

### 💻 Why This Node.js Egg?

This Node.js Universal Egg is part of the <a href="https://consolex1.com/" title="consolex1 Hosting Infrastructure">consolex1</a> ecosystem.

It is the recommended egg for Node.js deployments on consolex1 and receives regular updates to provide a consistent and reliable experience.

By making this Pterodactyl Node.js egg publicly available on GitHub, we also allow other Pterodactyl administrators, developers and hosting providers to benefit from the same implementation.

If you are looking for a reliable Node.js egg for your Pterodactyl server, this is the implementation recommended by consolex1.

### 👤 Developer & Project Owner

This project is developed and maintained by the founder of consolex1.

Discover the developer's profile, projects and background:

<div align="center">
<a href="https://me.consolex1.com/" title="Visit the official consolex1 Developer Profile">me.consolex1.com</a>
</div\>

### 🔗 Official Links

| Resource | Link |
| --- | --- |
| Official Website | <a href="https://consolex1.com/">consolex1.com</a> |
| Support  | <a href="https://discord.consolex1.com/">discord.consolex1.com</a> |
| Free Hosting | <a href="https://consolex1.com/">Discover Free Hosting</a> |
| Developer Profile | <a href="https://me.consolex1.com/">me.consolex1.com</a> |
| Node.js Egg | <a href="https://github.com/consolex1/pterodactyl-egg-nodejs">GitHub Repository</a> |
| Docker Images | <a href="https://github.com/consolex1/pterodactyl-egg-nodejs/pkgs/container/pterodactyl-egg-nodejs">GitHub Container Registry</a> |

## 📜 License

This project is licensed under the **Apache License 2.0**.

See the LICENSE file for more information.

---

<div align="center">

## 🚀 Looking for Free Node.js Hosting?

<a href="https://consolex1.com/" title="Free Node.js Hosting in France by consolex1">

# Discover consolex1

</a>

**Free Hosting for Node.js, Python Applications and Discord Bots.**

Deploy your Node.js applications with a French hosting provider powered by Pterodactyl.

This Node.js Universal Egg is regularly maintained and officially recommended by <a href="https://consolex1.com/">consolex1</a>.

<br>

**Made with ❤️ by <a href="https://me.consolex1.com/">consolex1</a>**

<a href="https://consolex1.com/">Official Website</a> · <a href="https://me.consolex1.com/">Developer Profile</a> · <a href="https://github.com/consolex1/">GitHub</a>

<br>

_Making hosting accessible to everyone._
