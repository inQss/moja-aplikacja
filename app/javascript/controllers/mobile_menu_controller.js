import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["sidebar", "backdrop", "toggle"]

  connect() {
    this.handleKeydown = this.handleKeydown.bind(this)
    document.addEventListener("keydown", this.handleKeydown)
  }

  disconnect() {
    document.removeEventListener("keydown", this.handleKeydown)
  }

  toggle() {
    if (this.sidebarTarget.classList.contains("is-open")) {
      this.close()
    } else {
      this.open()
    }
  }

  open() {
    this.sidebarTarget.classList.add("is-open")
    this.backdropTarget.classList.add("is-visible")
    this.toggleTarget.setAttribute("aria-expanded", "true")
    document.body.classList.add("mobile-menu-open")
  }

  close() {
    this.sidebarTarget.classList.remove("is-open")
    this.backdropTarget.classList.remove("is-visible")
    this.toggleTarget.setAttribute("aria-expanded", "false")
    document.body.classList.remove("mobile-menu-open")
  }

  handleKeydown(event) {
    if (event.key === "Escape") this.close()
  }
}
