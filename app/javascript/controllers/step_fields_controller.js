import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "template"]

  connect() {
    this.updatePositions()
  }

  add(event) {
    event.preventDefault()
    const html = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, Date.now())
    this.containerTarget.insertAdjacentHTML("beforeend", html)
    this.updatePositions()
  }

  remove(event) {
    event.preventDefault()
    const row = event.currentTarget.closest("[data-step-fields-row]")
    const destroyInput = row.querySelector("input[name*='[_destroy]']")
    if (destroyInput) {
      destroyInput.value = "1"
      row.hidden = true
    } else {
      row.remove()
    }
    this.updatePositions()
  }

  updatePositions() {
    const rows = this.containerTarget.querySelectorAll("[data-step-fields-row]:not([hidden])")
    rows.forEach((row, i) => {
      const pos = row.querySelector("input[name*='[position]']")
      if (pos) pos.value = i + 1
      const num = row.querySelector(".step-num")
      if (num) num.textContent = i + 1
    })
  }
}
