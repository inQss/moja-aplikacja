import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    delay: { type: Number, default: 5000 }
  }

  connect() {
    this.timeout = setTimeout(() => this.dismiss(), this.delayValue)
  }

  disconnect() {
    clearTimeout(this.timeout)
    clearTimeout(this.removeTimeout)
  }

  dismiss() {
    clearTimeout(this.timeout)
    this.element.classList.add("is-leaving")

    this.removeTimeout = setTimeout(() => {
      this.element.remove()
    }, 250)
  }
}
