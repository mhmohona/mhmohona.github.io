import { LiveSocket } from "phoenix_live_view"

let Hooks = {}
Hooks.DarkMode = {
  mounted() {
    const prefersDark = window.matchMedia("(prefers-color-scheme: dark)").matches
    const stored = localStorage.getItem("darkMode")
    const darkMode = stored ? stored === "true" : prefersDark
    
    if (darkMode) {
      document.documentElement.classList.add("dark")
    }
    
    this.el.addEventListener("click", () => {
      const isDark = document.documentElement.classList.contains("dark")
      if (isDark) {
        document.documentElement.classList.remove("dark")
        localStorage.setItem("darkMode", "false")
      } else {
        document.documentElement.classList.add("dark")
        localStorage.setItem("darkMode", "true")
      }
    })
  }
}

let liveSocket = new LiveSocket("/live", Phoenix.Socket, {
  params: { _csrf_token: document.querySelector("meta[name='csrf-token']").content },
  hooks: Hooks
})

liveSocket.connect()

window.addEventListener("phx:page-loading-stop", () => {
  liveSocket.connect()
})
