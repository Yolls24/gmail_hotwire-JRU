import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = []

  showDetail(event) {
    const messageId = event.currentTarget.id.split("_")[1]
    fetch(`/messages/${messageId}`, {
      headers: { Accept: "text/vnd.turbo-stream.html" }
    })
  }

  toggleActive(event) {
    document.querySelectorAll('.list-group-item').forEach(el => el.classList.remove('active'))
    event.currentTarget.classList.add('active')
  }
}
