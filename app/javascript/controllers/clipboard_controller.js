import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["source", "button", "label"];

  copy() {
    navigator.clipboard
      .writeText(this.sourceTarget.value)
      .then(() => this.confirm("Copied!"))
      .catch(() => {
        // No clipboard access (old browser, permission denied): leave the link selected.
        this.sourceTarget.select();
        this.confirm("Press Ctrl+C");
      });
  }

  // The label is hidden on phones, so the button also turns green for a moment.
  confirm(text) {
    const label = this.labelTarget.textContent;
    this.labelTarget.textContent = text;
    this.buttonTarget.classList.add("copied");
    setTimeout(() => {
      this.labelTarget.textContent = label;
      this.buttonTarget.classList.remove("copied");
    }, 2000);
  }
}
