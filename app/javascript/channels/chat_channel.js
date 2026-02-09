import consumer from "channels/consumer"

consumer.subscriptions.create("ChatChannel", {
  received(data) {
    const box = document.getElementById("messages")
    if (!box) return

    const wrapper = document.createElement("div")
    wrapper.className = "mb-2"

    const time = document.createElement("div")
    time.className = "small text-muted"
    time.textContent = data.time

    const content = document.createElement("div")
    content.textContent = data.content

    wrapper.appendChild(time)
    wrapper.appendChild(content)
    box.appendChild(wrapper)

    box.scrollTop = box.scrollHeight
  }
})
