# Webpack Project Template

A reusable Webpack setup for JavaScript web projects. This template includes a development server, automatic HTML generation, CSS extraction, image asset handling, and a production build configuration.

## Contents

1. [Webpack Configuration](#1-webpack-configuration)
    - [Imports and Current Directory](#11-imports-and-current-directory)
    - [Mode and Entry](#12-mode-and-entry)
    - [Output](#13-output)
    - [Source Maps](#14-source-maps)
    - [Development Server](#15-development-server)
    - [HTML Processing and Assets](#16-html-processing-and-assets)
    - [CSS Compatibility](#17-css-compatibility)

2. [Getting Started](#2-getting-started)
    - [Prerequisites](#21-prerequisites)
    - [Dependencies and Installation](#22-dependencies-and-installation)
    - [Build the Application](#23-build-the-application)
    - [Start the Development Server](#24-start-the-development-server)
    - [Project Structure](#25-project-structure)

---

## 1. Webpack Configuration

The `webpack.config.js` file contains the configuration used by Webpack to bundle the project, process assets, and run the development server.

Below is an explanation of its main settings.

### 1.1 Imports and Current Directory

```js
import path from "node:path";
import HtmlWebpackPlugin from "html-webpack-plugin";

const currentDirectory = import.meta.dirname;
```

- `node:path` provides utilities for resolving and working with file paths.
- `HtmlWebpackPlugin` generates the final HTML file and automatically includes the generated JavaScript and CSS bundles.
- `import.meta.dirname` provides the absolute path of the directory containing the configuration file.

**Compatibility:** `import.meta.dirname` is supported in Node.js 20.11.0 and later. For older Node.js versions, use the alternative method included in the configuration comments.

### 1.2 Mode and Entry

```js
mode: "development",
entry: {
    main: "./src/index.js",
},
```

- `mode` determines the build environment (`development` or `production`).
- `entry` specifies the starting JavaScript file for Webpack.

The entry name (`main`) is used in the output filename through the `[name]` placeholder.

### 1.3 Output

```js
output: {
    path: path.resolve(currentDirectory, "dist"),
    filename: "[name][contenthash].js",
    cssFilename: "styles[contenthash].css",
    clean: true,
    assetModuleFilename: "assets/[name][contenthash][ext]",
},
```

The `output` property controls where and how the generated files are stored.

- `path`: Specifies the output directory. In this template, all generated files are placed inside `dist`.
- `filename`: Defines the JavaScript bundle filename. `[name]` represents the entry name, while `[contenthash]` generates a hash based on the file content.
- `cssFilename`: Defines the name of the generated CSS file.
- `clean`: Removes the previous build files from the output directory before generating a new build.
- `assetModuleFilename`: Defines the folder and naming pattern for imported image assets. In this template, images are placed inside `dist/assets`.

### 1.4 Source Maps

```js
devtool: "eval-source-map",
```

Source maps help trace errors back to the original source files.

- `"eval-source-map"` is suitable for development.
- `"source-map"` generates separate source map files.
- `false` disables source maps.

For production builds, consider disabling source maps unless required.

### 1.5 Development Server

```js
devServer: {
    static: {
        directory: path.resolve(currentDirectory, "dist"),
    },
    watchFiles: ["./src/template.html"],
    port: 3300,
    open: true,
    hot: true,
    compress: true,
    historyApiFallback: true,
},
```

The development server provides a local environment for testing the application.

- `static.directory`: Directory from which static files are served.
- `watchFiles`: Watches the HTML template for changes.
- `port`: Sets the development server port.
- `open`: Opens the application automatically in the browser.
- `hot`: Enables Hot Module Replacement (HMR), where supported.
- `compress`: Enables gzip compression.
- `historyApiFallback`: Supports client-side routing by serving the main HTML page for applicable requests.

**Note:** Keep the main HTML template at `src/template.html`. HtmlWebpackPlugin automatically injects the generated JavaScript and CSS bundles.

### 1.6 HTML Processing and Assets

`HtmlWebpackPlugin` generates the final HTML file, injects the bundled JavaScript and CSS, and supports dynamic template values. It can also inject favicon file directly from config file.

```js
new HtmlWebpackPlugin({
    title: "webpack App",
    filename: "index.html",
    template: "src/template.html",
    favicon: "src/assets/favicon.svg",
}),
```

Use the following expression in `template.html` for a dynamic page title:

```html
<title><%= htmlWebpackPlugin.options.title %></title>
```

**HTML Asset Handling**

`html-loader` processes asset references (such as images) directly written in HTML files and adds them to Webpack's dependency graph.

```js
{
    test: /\.html$/i,
    use: ["html-loader"],
},
```

**Important:** Applying `html-loader` to the main template can interfere with HtmlWebpackPlugin's default EJS template processing. Choose the appropriate approach:

- **For favicon only:** Use HtmlWebpackPlugin's `favicon` option:

    ```js
    new HtmlWebpackPlugin({
        title: "webpack App",
        template: "src/template.html",
        favicon: "./src/assets/favicon.ico",
    }),
    ```

- **For dynamic page titles:** Exclude the main template from the `html-loader` rule:

    ```js
    {
        test: /\.html$/i,
        exclude: path.resolve(currentDirectory, "src/template.html"),
        use: ["html-loader"],
    },
    ```

    This allows HtmlWebpackPlugin to process the main template while retaining `html-loader` for other HTML files.

**Note:** When the main template is excluded, its directly referenced images will not be processed by `html-loader`. Use JavaScript asset imports or static asset copying for those files.

### 1.8 CSS Compatibility

This template uses Webpack's built-in CSS support, available in Webpack 5.109.0 and later. Import stylesheets directly into JavaScript:

```js
import "./styles.css";
```

Webpack extracts the stylesheet into a separate CSS file, named according to `output.cssFilename`.

For older Webpack versions, install `css-loader` and `style-loader` and use the alternative CSS rule included in the configuration comments.

[Back to Contents](#contents)

---

## 2. Getting Started

Follow these steps to set up and run a project using this template.

### 2.1 Prerequisites

Make sure the following are installed:

- [Node.js](https://nodejs.org/) — Node.js 20.11.0 or later is required for `import.meta.dirname`.
- [npm](https://www.npmjs.com/) — Installed automatically with Node.js.
- [Git](https://git-scm.com/) — Optional, but recommended for version control.

### 2.2 Dependencies and Installation

The `package.json` file contains project metadata, npm scripts, and the dependencies required by Webpack.

The main Webpack dependencies included in this template are:

<!-- prettier-ignore -->
| Package | Purpose |
|---|---|
| `webpack` | Core bundling tool. |
| `webpack-cli` | Runs Webpack commands. |
| `webpack-dev-server` | Provides a local development server. |
| `html-webpack-plugin` | Generates the HTML file and injects bundled assets. |

Customize the dependencies according to your project requirements:

- Keep `webpack` and `webpack-cli` for the build workflow.
- Keep `html-webpack-plugin` if you use its HTML generation features.
- Keep `webpack-dev-server` if you use the local development server.
- Remove unnecessary dependencies and their corresponding npm scripts.

To remove or add a dependency:

```bash
npm uninstall package-name
npm install package-name
```

After reviewing `package.json`, install the required dependencies:

```bash
npm install
```

Keep `package.json` and `package-lock.json` in version control to maintain a reproducible dependency setup.

### 2.3 Build the Application

Run:

```bash
npm run build
```

This generates the bundled application inside the `dist` directory.

The build mode is controlled by the `mode` property in `webpack.config.js`, unless overridden through command-line options.

Recommended npm scripts:

```json
"scripts": {
    "build": "webpack",
    "dev": "webpack serve"
}
```

With `mode: "development"` in the Webpack configuration:

| Command         | Purpose                                                   |
| --------------- | --------------------------------------------------------- |
| `npm run dev`   | Starts the development server at `http://localhost:3300`. |
| `npm run build` | Generates the application build in `dist`.                |
| `npx webpack`   | Runs Webpack directly using the configured mode.          |

**Production Build (Optional)**

To generate a production build without changing `webpack.config.js`:

```bash
npx webpack --mode production
```

Alternatively, add a separate script:

```json
"build:prod": "webpack --mode production"
```

Then run:

```bash
npm run build:prod
```

An explicitly supplied `--mode` option overrides the configuration's mode for that execution only.

The generated `dist` directory contains the final HTML file, JavaScript bundles, extracted CSS, and imported image assets.

### 2.4 Start the Development Server

Run:

```bash
npm run dev
```

The development server starts on the configured port and opens the application in your browser.

Default address:

```text
http://localhost:3300
```

Changes to source files are reflected in the browser through the configured refresh and hot-reloading features.

### 2.5 Project Structure

The template follows this general directory structure:

```text
project/
│
├── src/
│   ├── assets/
│   ├── index.js
│   ├── styles.css
│   └── template.html
│
├── dist/                       # Generated build files
├── node_modules/               # Installed dependencies
├── .gitignore
├── GITHUB-PAGES-DEPLOYMENT.md  # Deployment guide
├── package.json
├── package-lock.json
├── README.md                   # Customize for your project
├── WEBPACK-GUIDE.md            # Webpack configuration guide
└── webpack.config.js
```

Organize the files inside `src` according to your application requirements.

The `dist` and `node_modules` directories should normally be excluded from version control on the source-code branch.

[Back to Contents](#contents)

---
