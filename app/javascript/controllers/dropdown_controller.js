import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  submitOnChange() {
    this.element.form.requestSubmit() // triggers the form submit
  }
}
