import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "panel"]

  switch(event) {
    const panelName = event.currentTarget.dataset.panel

    this.tabTargets.forEach(tab => {
      const active = tab.dataset.panel === panelName
      tab.classList.toggle("bg-white", active)
      tab.classList.toggle("shadow-sm", active)
      tab.classList.toggle("font-medium", active)
      tab.classList.toggle("text-gray-900", active)
      tab.classList.toggle("text-gray-500", !active)
    })

    this.panelTargets.forEach(panel => {
      panel.hidden = panel.dataset.tabPanel !== panelName
    })
  }
}
