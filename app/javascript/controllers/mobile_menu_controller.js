import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu", "openIcon", "closeIcon"]

  toggle() {
    const menu = this.menuTarget
    const isOpen = !menu.classList.contains("hidden")

    if (isOpen) {
      this.close()
    } else {
      this.open()
    }
  }

  open() {
    const menu = this.menuTarget
    menu.classList.remove("hidden")
    requestAnimationFrame(() => {
      menu.classList.remove("opacity-0", "-translate-y-2")
      menu.classList.add("opacity-100", "translate-y-0")
    })
    this.openIconTarget.classList.add("hidden")
    this.closeIconTarget.classList.remove("hidden")
  }

  close() {
    const menu = this.menuTarget
    menu.classList.remove("opacity-100", "translate-y-0")
    menu.classList.add("opacity-0", "-translate-y-2")
    menu.addEventListener("transitionend", () => {
      menu.classList.add("hidden")
    }, { once: true })
    this.openIconTarget.classList.remove("hidden")
    this.closeIconTarget.classList.add("hidden")
  }
}
