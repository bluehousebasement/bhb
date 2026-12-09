# Basement Sessions: starter site

A static Hugo site. The Internet Archive stores and streams the audio; this site holds the writing.

## One-time setup (on your computer)
1. Install Hugo, version 0.163 or newer (https://gohugo.io/installation/). The standard edition is all you need.
2. Edit `hugo.toml`: set `title` and `description`, and check `timeZone`.
3. Replace the example session in `content/sessions/` and the text in `content/about.md`.
4. Run `hugo server -D` and open the address it prints.

## Publishing a session
1. Upload the files: `./upload_session.sh <identifier> <folder> "<title>"`
2. Make the post: `hugo new sessions/2026-12-12-band-name`
3. Fill in the front matter (the script prints the `ia:` line), add `cover.jpg` beside `index.md`, and write the notes.
4. Set `draft: false`. Keep `date` on or before today: Hugo hides future-dated posts.
5. Commit and push to GitHub. The site rebuilds and goes live by itself.

## Putting the site online with GitHub Pages
1. Create a repository on GitHub and push this project to its `main` branch.
2. In the repository, open Settings > Pages and set Source to **GitHub Actions**.
3. Open the Actions tab. The workflow in `.github/workflows/hugo.yaml` runs on every push. When it turns green, the link to your site is shown under the deploy step.

The workflow passes the correct web address to Hugo on its own, so you do not need to set `baseURL`.

## Where things are
- `layouts/`: page templates. `layouts/partials/ia-player.html` builds the player and download links.
- `assets/css/main.css`: all styling, with the colors at the top.
- `archetypes/sessions/index.md`: the blank session template.
- In any post body, `{{< ia "identifier" >}}` embeds a player wherever you put it.
