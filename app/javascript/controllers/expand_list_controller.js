import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["extra", "button", "label"];
  static values = {
    expandLabel: String,
    collapseLabel: String,
  };

  toggle() {
    const isHidden = this.extraTarget.classList.toggle("hidden");
    const isExpanded = !isHidden;

    this.buttonTarget.setAttribute("aria-expanded", String(isExpanded));
    this.labelTarget.textContent = isExpanded ? this.collapseLabelValue : this.expandLabelValue;
  }
}
