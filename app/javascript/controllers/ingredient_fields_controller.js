import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "template"]

  connect() {
    this.updatePositions()
    this.containerTarget.querySelectorAll("[data-ingredient-fields-row]").forEach(row => {
      this.syncAmount(row)
    })
  }

  add(event) {
    event.preventDefault()
    const html = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, Date.now())
    this.containerTarget.insertAdjacentHTML("beforeend", html)
    this.updatePositions()
  }

  remove(event) {
    event.preventDefault()
    const row = event.currentTarget.closest("[data-ingredient-fields-row]")
    const destroyInput = row.querySelector("input[name*='[_destroy]']")
    if (destroyInput) {
      destroyInput.value = "1"
      row.hidden = true
    } else {
      row.remove()
    }
    this.updatePositions()
  }

  unitChange(event) {
    this.syncAmount(event.currentTarget.closest("[data-ingredient-fields-row]"))
  }

  syncAmount(row) {
    const unitSelect = row.querySelector("select[name*='[unit]']")
    const amountInput = row.querySelector("input[name*='[amount]']")
    if (!unitSelect || !amountInput) return
    const isTekiryo = unitSelect.value === "適量"
    amountInput.disabled = isTekiryo
    amountInput.classList.toggle("opacity-30", isTekiryo)
    if (isTekiryo) amountInput.value = ""
  }

  updatePositions() {
    const rows = this.containerTarget.querySelectorAll("[data-ingredient-fields-row]:not([hidden])")
    rows.forEach((row, i) => {
      const pos = row.querySelector("input[name*='[position]']")
      if (pos) pos.value = i
    })
  }
}
