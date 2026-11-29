# Webpack Project Template

A reusable Webpack setup for JavaScript web projects. This template includes a development server, automatic HTML generation, CSS extraction, image asset handling, and a production build configuration.

## Contents

1. [Webpack Configuration](#1-webpack-configuration)
2. [Getting Started](#2-getting-started)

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

- `mode` determines whether Webpack builds the application for development or production. Change it to `"production"` when preparing a production build.
- `entry` specifies the starting JavaScript file from which Webpack begins building the application.

The entry name (`main`) is also used in the output filename through the `[name]` placeholder.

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

Source maps help identify errors in the original source files instead of showing only the bundled code.

- `"eval-source-map"` is suitable for development.
- `"source-map"` generates separate source map files.
- `false` disables source map generation.

For production builds, consider disabling source maps unless they are specifically needed.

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

The development server provides a local environment for running and testing the application.

- `static.directory`: Specifies the directory from which static files are served.
- `watchFiles`: Watches the HTML template for changes and triggers a browser refresh.
- `port`: Sets the local server port. The default in this template is `3300`.
- `open`: Automatically opens the application in the browser when the server starts.
- `hot`: Enables Hot Module Replacement (HMR), where supported.
- `compress`: Enables gzip compression for served files.
- `historyApiFallback`: Redirects requests to the main HTML page, which is useful for applications using client-side routing.

**Important:** Keep the HTML template at `src/template.html`. Do not manually add script or stylesheet links for the generated bundles; HtmlWebpackPlugin handles their inclusion.

### 1.6 Module Rules

```js
module: {
    rules: [
        {
            test: /\.html$/i,
            use: ["html-loader"],
        },
        {
            test: /\.(png|svg|jpg|jpeg|gif|webp)$/i,
            type: "asset/resource",
        },
    ],
},
```

Module rules tell Webpack how to process different file types.

**HTML rule**

`html-loader` processes HTML files and detects asset references, such as images linked directly inside `template.html`. These references are added to Webpack's dependency graph.

**Image rule**

`asset/resource` handles image files and emits them into the output directory. It works with images discovered by `html-loader` as well as images imported directly into JavaScript files.

The output location and naming pattern are controlled by `assetModuleFilename`.

### 1.7 HtmlWebpackPlugin

```js
plugins: [
    new HtmlWebpackPlugin({
        title: "webpack App",
        filename: "index.html",
        template: "src/template.html",
    }),
],
```

HtmlWebpackPlugin generates the final HTML file using the specified template.

- `title`: Provides the page title. It can be accessed inside the template using `<%= htmlWebpackPlugin.options.title %>`.
- `filename`: Defines the name of the generated HTML file.
- `template`: Specifies the source HTML template.

The plugin also injects the generated JavaScript and CSS bundle references into the output HTML.

### 1.8 CSS Compatibility

This template uses Webpack's built-in CSS support, available by default in Webpack 5.109.0 and later. You can import a stylesheet directly into JavaScript:

```js
import "./styles.css";
```

Webpack processes the stylesheet and extracts it into a separate CSS file. Its filename is controlled by `output.cssFilename`.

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

### 2.2 Install Dependencies

After cloning or downloading the project, open a terminal in the project directory and run:

```bash
npm install
```

This installs the dependencies listed in `package.json` and creates the `node_modules` directory.

### 2.3 Build the Application

Run the following command:

```bash
npm run build
```

This executes the `build` script defined in `package.json` and generates the bundled application inside the `dist` directory.

The build mode is controlled by the `mode` property in `webpack.config.js`, unless explicitly overridden through command-line options.

For this template, the recommended `package.json` scripts are:

```json
"scripts": {
    "build": "webpack",
    "dev": "webpack serve"
}
```

With this configuration and `mode: "development"` in `webpack.config.js`:

| Command         | Purpose                                                  | Webpack Mode |
| --------------- | -------------------------------------------------------- | ------------ |
| `npm run dev`   | Starts the development server at `http://localhost:3300` | Development  |
| `npm run build` | Generates the application build inside `dist`            | Development  |
| `npx webpack`   | Runs Webpack directly to generate a build                | Development  |

**Understanding the difference:**

- `npm run dev` starts the Webpack development server. It serves the application locally and provides development features such as automatic browser refresh.
- `npm run build` generates bundled application files inside `dist`. It does not start the development server.
- `npx webpack` runs Webpack directly through the command line. Without an explicit mode option, it uses the mode specified in `webpack.config.js`.

**Generating a production build (optional):**

If you want to generate a production build without changing `webpack.config.js`, you can explicitly specify the mode:

```bash
npx webpack --mode production
```

Alternatively, you can add a separate script to `package.json`:

```json
"scripts": {
    "build": "webpack",
    "build:prod": "webpack --mode production",
    "dev": "webpack serve"
}
```

You can then generate a production build using:

```bash
npm run build:prod
```

**Note:** An explicitly supplied `--mode` option overrides the `mode` property in `webpack.config.js` for that execution only. It does not modify the configuration file.

The generated files include:

- `index.html` — The final HTML page.
- JavaScript bundle(s).
- Extracted CSS file(s).
- Imported image assets inside the `assets` directory.

[Back to Contents](#contents)

### 2.4 Start the Development Server

Run:

```bash
npm run dev
```

Webpack starts the development server using the configured port and opens the application in your browser.

By default, the application will be available at:

```text
http://localhost:3300
```

Changes to the source files can be reflected in the browser through the development server's refresh and hot-reloading features.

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
├── dist/                  # Generated build files
├── node_modules/          # Installed dependencies
├── .gitignore
├── package.json
├── package-lock.json
└── webpack.config.js
```

You can organize the files inside `src` according to the requirements of your application.

The `dist` and `node_modules` directories should normally be excluded from version control on the source-code branch.

[Back to Contents](#contents)

---
