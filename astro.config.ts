import { defineConfig } from "astro/config"
import yinyang from "astro-theme-yinyang"

export default defineConfig({
  site: "https://cattle0horse.github.io",
  redirects: { "/posts": "/" },
  integrations: [
    yinyang({
      title: "CattleHorse's Blog",
      description: "By accumulating small steps, one can reach a thousand miles.",
      author: "CattleHorse",
      language: "zh-CN",
      timeZone: "Asia/Shanghai",
      favicon: "logo.png",
      navigation: [
        { label: "Blog", href: "/", icon: "home", section: "/posts/" },
        { label: "Notes", href: "/notes/", icon: "notes", section: "/notes/" },
        { label: "Tags", href: "/tags/", icon: "tags", section: "/tags/" },
        { label: "RSS", href: "/index.xml", icon: "rss" },
        { label: "Github", href: "https://github.com/cattle0horse", icon: "github" }
      ],
      editPage: { repository: "Cattle0Horse/Cattle0Horse.github.io", branch: "main" }
    })
  ]
})
