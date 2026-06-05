import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="character-counter"
export default class extends Controller {
  static targets = ["input", "count", "submit"]
  static values = { max: { type: Number, default: 280 } }

  connect() {
    this.update()
  }

  update() {
    const length = this.inputTarget.value.length
    this.countTarget.textContent = `${length}/${this.maxValue}`

    if (length > this.maxValue) {
      this.countTarget.classList.add("text-rose-600", "font-bold")
      this.countTarget.classList.remove("text-slate-500")
      this.submitTarget.disabled = true
      this.submitTarget.classList.add("opacity-50", "cursor-not-allowed")
    } else {
      this.countTarget.classList.remove("text-rose-600", "font-bold")
      this.countTarget.classList.add("text-slate-500")
      this.submitTarget.disabled = false
      this.submitTarget.classList.remove("opacity-50", "cursor-not-allowed")
    }
  }

  resetCount() {
    setTimeout(() => {
      this.update()
    }, 10)
  }
}
