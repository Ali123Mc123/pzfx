const folder_name = "pzfx";

const BUTTON = {
  ENTER: 13,
  CAPS: 20,
  F: 70,
  ESC: 27,
  F5: 116,
  F4: 115,
};

let IS_CASTING = false;

let Listeners = [];

let INIT = false;

var actions = document.querySelectorAll("#pzfx-hud .action");
var actions2 = document.querySelectorAll("#pzfx-skill-hud .action");

var actionObjs = [];
var cd;
var gcd = document.querySelector("#gcd");

// Request animationFrame

window.requestAnimationFrame = (function () {
  return (
    window.requestAnimationFrame ||
    window.webkitRequestAnimationFrame ||
    window.mozRequestAnimationFrame ||
    window.oRequestAnimationFrame ||
    window.msRequestAnimationFrame ||
    function (callback) {
      window.setTimeout(callback, 1000 / 60);
    }
  );
})();

function compare(a, b) {
  if (a.sort < b.sort) {
    return -1;
  }
  if (a.sort > b.sort) {
    return 1;
  }
  return 0;
}

Listeners["UpdatePositionUI"] = function (data) {
  savePosition();
};

Listeners["UpdateUI"] = function (data) {
  const settingsObj = data.settings;
  $("#pzfx-hud").css("position", "relative");
  $("#pzfx-hud").css("left", settingsObj["left"]);
  $("#pzfx-hud").css("right", settingsObj["right"]);
  $("#pzfx-hud").css("top", settingsObj["top"]);
  $(".container").css("zoom", settingsObj["zoom"]);
  $("#pzfx-hud .actions").css("display", settingsObj["display"]);
  let skillLeft = parseInt(settingsObj["left"]);
  // --- HUD secondario (skill) ---
  if (settingsObj["display"] == "flex") {
    skillLeft = skillLeft + 20;
  } else {
    skillLeft = skillLeft - 64;
  }

  $("#pzfx-skill-hud").css("position", "relative");
  $("#pzfx-skill-hud").css("left", skillLeft + "px");
  $("#pzfx-skill-hud").css("right", settingsObj["right"]);

  let skillTop = parseInt(settingsObj["top"]); // + 80

  if (settingsObj["display"] != "flex") {
    skillTop = skillTop - 83;
  }

  $("#pzfx-skill-hud").css("top", skillTop + "px");

  $(".container2").css("zoom", settingsObj["zoom"]);
  $("#pzfx-skill-hud .actions2").css("display", settingsObj["display"]);
};

Listeners["ActiveSpellUI"] = function (data) {
  $("#pzfx-hud").draggable();
  //$("#pzfx-skill-hud").draggable();

  const onlyClass = data.isClass || false;

  if (!onlyClass) {
    $("#pzfx-hud").show();
  }

  $("#pzfx-hud .action").remove(); // rimuvovo le spell
  $("#pzfx-skill-hud .action").remove();

  const jsonArray = JSON.parse(data.data);
  const spellsObject = jsonArray;

  if (spellsObject) {
    let spells = Object.keys(spellsObject).map((key) => spellsObject[key]);
    spells = spells.sort(compare);
    for (let i = 0; i < spells.length; i++) {
      const spell = spells[i];
      if (spell.learned == true && !spell.disabled) {
        const spelHtml =
          ' <div id="action-' +
          spell.id +
          '" class="action" data-keybind="1">' +
          '<div class="key">' +
          spell.sort +
          "</div>" +
          '<div class="action-internal">' +
          '<div class="contents">' +
          '<span id="readyin- ' +
          spell.id +
          '" class="readyin"></span>' +
          '<img class="img-' +
          spell.id +
          '" id="' +
          spell.id +
          '" src="' +
          spell.src +
          '" alt="">' +
          "</div>" +
          '<canvas class="status"></canvas>' +
          "</div>";
        ("</div>");

        if (spell.isClasse && spell.id != "active_class") {
          $(".actions2").append(spelHtml);
        } else if (!onlyClass) {
          $(".actions").append(spelHtml);
        } else if (spell.id == "active_class") {
          $(".actions").append(spelHtml);
        }
      }
    }
  }
  if (!INIT) {
    init();
  }
};

function removeActive(spell) {
  setTimeout(function () {
    $("#" + spell).removeClass("active-spell");
  }, 5100);
}

Listeners["RunaOn"] = function (data) {
  const spell = JSON.parse(data.data);
  $("#" + spell.id).attr("src", spell.on);
  $("#" + spell.id).addClass("active-spell");
  removeActive(spell.id);
};

Listeners["RunaOff"] = function (data) {
  const spell = JSON.parse(data.data);
  $("#" + spell.id).attr("src", spell.off);
};

Listeners["ShowSpellUI"] = function (data) {
  $("#" + data.data).addClass("show");
  $("#action-" + data.data).removeClass("disabled-spell");
  $("#" + data.data).addClass("active-spell");
  removeActive(data.data);
};

Listeners["ShowSpellUI2"] = function (data) {
  $("#action-" + data.data).show(); // for albe
  $("#" + data.data).addClass("active-spell");
  removeActive(data.data);
};

Listeners["HideSpellUI"] = function (data) {
  $("#action-" + data.data).addClass("disabled-spell");
};

Listeners["HideSpellUI2"] = function (data) {
  $("#action-" + data.data).hide();
};

Listeners["ClearUI"] = function (data) {
  $("#pzfx-hud").hide();
};

Listeners["ClearUIClassic"] = function (data) {
  $(".actions .action").hide();
  $("#action-" + "active_class").show();
  $("#action-" + "active_class").addClass("active-spell");
  removeActive("action-active_class");
};

// ShowClassicBar
Listeners["ShowUI"] = function (data) {
  $("#pzfx-hud").show();
  $(".actions .action").each(function () {
    if ($(this).attr("id") !== "active_class") {
      $(this).show();
    }
  });
};

// pzfx-skills
Listeners["ClearUISkills"] = function (data) {
  $("#pzfx-skill-hud").hide();
};

Listeners["ShowUISkills"] = function (data) {
  $("#pzfx-skill-hud").show();
};

Listeners["PlaySound"] = function (data) {
  const soundId = data.data;
  PlaySound("./assets/spell/audio/" + soundId + ".ogg");
};

Listeners["Cd"] = function (data) {
  const cd = JSON.parse(data.data);
  var action = new Cooldown(document.querySelector("#action-" + cd.id));
  if (action != null) {
    action.initiateCooldown(cd.time);
  }
};

$(function () {
  window.addEventListener("message", (event) => {
    let type = event.data.type;
    if (event.data.action == "close") {
      closeUI();
    }
    if (Listeners[type]) Listeners[type](event.data);
  });

  window.addEventListener("keyup", function onEvent(event) {
    // Close menu when key is released
    if (event.keyCode == BUTTON.F4) {
      DropMenu();
    }
  });
});

async function DropMenu() {
  try {
    await fetch("https://" + folder_name + "/DropMenu", {
      method: "POST",
      body: JSON.stringify({}),
    });
  } catch (error) {
    return;
  }
}

async function closeUI() {
  $("#pzfx-hud").hide();
  try {
    await fetch("https://" + folder_name + "/CloseSpellUI", {
      method: "POST",
      body: JSON.stringify({}),
    });
  } catch (error) {
    return;
  }
}

async function savePosition() {
  try {
    await fetch("https://" + folder_name + "/SavePosition", {
      method: "POST",
      body: JSON.stringify({
        left: $("#pzfx-hud").css("left"),
        right: $("#pzfx-hud").css("right"),
        top: $("#pzfx-hud").css("top"),
      }),
    });
  } catch (error) {
    return;
  }
}

async function execute(spellEp) {
  try {
    await fetch("https://" + folder_name + spellEp, {
      method: "POST",
      body: JSON.stringify({}),
    });
  } catch (error) {
    return;
  }
}

// utils
PlaySound = function (src) {
  var audio = new Audio(src);
  audio.loop = false;
  audio.volume = 0.3;
  audio.play();
};

function init() {
  INIT = true;
  window.addEventListener(
    "load",
    function () {
      FastClick.attach(document.body);
    },
    false
  );
}

function Cooldown(el) {
  if (el != null) {
    this.canvas = el.querySelector("canvas");
    this.cd = cd;
    this.ctx = this.canvas.getContext("2d");
    this.element = el;
    this.keybind = el.getAttribute("data-keybind");
    this.timer;
    this.timerStart;

    this.clearCanvas = function () {
      this.ctx.setTransform(1, 0, 0, 1, 0, 0);
      this.ctx.clearRect(0, 0, this.canvas.width, this.canvas.height);
    };

    this.endCooldown = function () {
      this.clearCanvas();
      this.timer = null;

      var canvas = this.canvas;
      var ctx = this.canvas.getContext("2d");
      ctx.fillStyle = "rgba(253, 255, 173, 0.5)";
      ctx.fillRect(0, 0, canvas.width, canvas.height);
      window.setTimeout(function () {
        ctx.clearRect(0, 0, canvas.width, canvas.height);
      }, 20);
      this.element.querySelector("img").style.opacity = 1;
    };

    this.gaugeCooldown = function () {
      if (!this.timer) {
        if (gcd.checked) {
          Array.prototype.forEach.call(actionObjs, function (el, i) {
            if (!actionObjs[i].timer) {
              actionObjs[i].initiateCooldown();
            }
          });
        } else {
          this.initiateCooldown();
        }
      }
    };

    this.initiateCooldown = function (cdtime) {
      this.cd = cdtime;
      if (!this.timer) {
        this.timer = window.setTimeout(this.endCooldown.bind(this), this.cd);
        this.timerStart = new Date().getTime();
        this.runCooldown();
      }
    };

    this.runCooldown = function () {
      if (this.timer) {
        //window.setTimeout(this.element.querySelector(".readyin").innerHTML(""), this.cd);
        this.element.querySelector("img").style.opacity = 0.5;
        var timeElapsed = new Date().getTime() - this.timerStart;
        var timeElapsedPercentage = timeElapsed / this.cd;
        var degrees = 360 * timeElapsedPercentage;

        var readyin = (this.cd - timeElapsed) / 1000;
        if (readyin > 1.0) {
          if (readyin > 100) {
            this.element.querySelector(".readyin").style.left = 39;
          } else if (readyin > 10) {
            this.element.querySelector(".readyin").style.left = 44.5;
          } else if (readyin < 10) {
            this.element.querySelector(".readyin").style.left = 48;
          }
          this.element.querySelector(".readyin").innerHTML = readyin.toFixed(0);
        } else {
          this.element.querySelector(".readyin").innerHTML = "";
        }

        var canvas = this.canvas;
        var ctx = this.canvas.getContext("2d");
        var hypoteneuse = Math.sqrt(
          Math.pow(this.element.clientWidth, 2) +
            Math.pow(this.element.clientHeight, 2)
        );
        ctx.setTransform(1, 0, 0, 1, 0, 0);
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        hypoteneuse = hypoteneuse - 20;
        canvas.height = 56;
        canvas.width = 56;

        //canvas.style.marginLeft = -hypoteneuse / 10 + "px";
        //canvas.style.marginTop = hypoteneuse / 2 + "px";

        ctx.fillStyle = "rgba(0, 0, 0, 0.5)";

        ctx.translate(canvas.width / 2, canvas.height / 2);
        ctx.rotate(-Math.PI / 2);

        ctx.beginPath();
        ctx.moveTo(0, 0);
        ctx.lineTo(
          (hypoteneuse / 2) * Math.cos(0).toFixed(15),
          (hypoteneuse / 2) * Math.sin(0).toFixed(15)
        );
        ctx.lineWidth = 2;
        ctx.strokeStyle = "rgba(255, 255, 255, 0.9)";

        ctx.shadowColor = "rgba(255, 255, 255, 0.6)";
        ctx.shadowBlur = 10;

        ctx.stroke();
        ctx.moveTo(0, 0);
        ctx.lineTo(
          (hypoteneuse / 2) * Math.cos((degrees * Math.PI) / 180).toFixed(15),
          (hypoteneuse / 2) * Math.sin((degrees * Math.PI) / 180).toFixed(15)
        );
        ctx.stroke();

        ctx.shadowColor = null;
        ctx.shadowBlur = null;

        //ctx.arc(0, 0, hypoteneuse / 2, degrees * Math.PI / 180, Math.PI * 2, false);
        ctx.fill();
        ctx.closePath();

        requestAnimationFrame(this.runCooldown.bind(this));
      }
    };
  }
}
