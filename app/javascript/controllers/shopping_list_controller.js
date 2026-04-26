import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["form"]

  autoSubmit() {
    clearTimeout(this.timer)
    this.timer = setTimeout(() => this.formTarget.requestSubmit(), 600)
  }

  disconnect() {
    clearTimeout(this.timer)
  }
}
