// Entry point for the build script in your package.json
import "@hotwired/turbo-rails";
import "./controllers";
import "preline/dist/preline.js";
import { createIcons, icons } from "lucide";

const initPreline = () => {
  if (window.HSDropdown) {
    window.HSDropdown.autoInit();
  }
  if (window.HSAccordion) {
    window.HSAccordion.autoInit();
  }
  if (window.HSOverlay) {
    for (const { element } of window.$hsOverlayCollection ?? []) {
      element.destroy();
      element.el.classList.add(element.hiddenClass);
    }
    window.HSOverlay.autoInit();
  }
  if (window.HSCollapse) {
    window.HSCollapse.autoInit();
  }
};

const initLucideIcons = () => {
  createIcons({
    icons: icons,
    nameAttr: "data-lucide",
    attrs: {
      class: "inline-flex w-5 h-5",
    },
  });
};

// Expose lucide to window for controllers to use
window.lucide = { createIcons: initLucideIcons };

document.addEventListener("turbo:render", initPreline);
document.addEventListener("turbo:load", initPreline);
document.addEventListener("turbo:render", initLucideIcons);
document.addEventListener("turbo:load", initLucideIcons);

document.addEventListener("turbo:frame-load", (event) => {
  const saved = event.target.id === "rating_modal" && event.target.querySelector("[data-saved]");
  if (saved) {
    window.HSOverlay.close("#rating-modal");
    Turbo.session.refresh(window.location.href);
  }
});
document.addEventListener("turbo:frame-load", initLucideIcons);
