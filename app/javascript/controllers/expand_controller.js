import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["extra", "button"]

  show() {
    this.extraTarget.hidden = false
    this.buttonTarget.hidden = true
  }
}
