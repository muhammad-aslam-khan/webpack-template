import generateJoke from "./generateJoke.js";
import "./styles.css";

import laughEmoji from "./assets/laughing-emoji.svg";

const laughImg = document.getElementById("laughImg");
laughImg.src = laughEmoji;

console.log(generateJoke());
