import { Controller } from "@hotwired/stimulus"
import { createConsumer } from "@rails/actioncable"

export default class extends Controller {
  static targets = ["messages", "input"]
  static values = { meetingId: Number }

  connect() {
    this.channel = createConsumer().subscriptions.create(
      { channel: "MeetingChatChannel", meeting_id: this.meetingIdValue },
      {
        received: (data) => this.appendMessage(data)
      }
    )
    this.scrollToBottom()
  }

  disconnect() {
    if (this.channel) this.channel.unsubscribe()
  }

  send(event) {
    event.preventDefault()
    const content = this.inputTarget.value.trim()
    if (!content) return

    const csrfToken = document.querySelector("meta[name='csrf-token']")?.content
    const formData = new FormData()
    formData.append("message[content]", content)

    fetch(`/meetings/${this.meetingIdValue}/messages`, {
      method: "POST",
      headers: {
        "X-CSRF-Token": csrfToken,
        "Accept": "application/json"
      },
      body: formData
    })

    this.inputTarget.value = ""
  }

  appendMessage(data) {
    const avatar = data.has_avatar
      ? `<img src="${data.avatar_url}" class="w-8 h-8 rounded-full object-cover" />`
      : `<div class="w-8 h-8 rounded-full bg-violet-600 text-white flex items-center justify-center font-semibold text-xs">${data.initial}</div>`

    const html = `
      <div class="flex items-start gap-3">
        ${avatar}
        <div>
          <div class="flex items-center gap-2">
            <span class="text-sm font-medium text-gray-900">${this.escapeHtml(data.email)}</span>
            <span class="text-xs text-gray-400">${this.escapeHtml(data.created_at)}</span>
          </div>
          <p class="text-gray-700 mt-0.5">${this.escapeHtml(data.content)}</p>
        </div>
      </div>
    `
    this.messagesTarget.insertAdjacentHTML("beforeend", html)
    this.scrollToBottom()
  }

  scrollToBottom() {
    this.messagesTarget.scrollTop = this.messagesTarget.scrollHeight
  }

  escapeHtml(text) {
    const div = document.createElement("div")
    div.textContent = text
    return div.innerHTML
  }
}
