# yt-dlp commands
# @doc [yt-dlp <url>] Download a video at the best quality
# @doc [yt-dlp -f "bv*+ba/b" <url>] Download best video + best audio merged
# @doc [yt-dlp -f "ba" <url>] Download audio only (best quality)
# @doc [yt-dlp -x --audio-format mp3 <url>] Download and convert audio to MP3
# @doc [yt-dlp -x --audio-format mp3 --embed-thumbnail <url>] MP3 with embedded cover art
# @doc [yt-dlp -f "ba[height<=720]" <url>] Download best format up to 720p
# @doc [yt-dlp -S "res:1080" <url>] Sort formats and cap resolution at 1080p
# @doc [yt-dlp -F <url>] List all available formats and qualities
# @doc [yt-dlp -f <format-id> <url>] Download a specific format ID (see -F)
# @doc [yt-dlp --list-subs <url>] List available subtitles for a video
# @doc [yt-dlp --write-subs --sub-langs en <url>] Download English subtitles
# @doc [yt-dlp --write-auto-subs --sub-langs en <url>] Download auto-generated subtitles
# @doc [yt-dlp --embed-subs <url>] Embed subtitles into the downloaded file
# @doc [yt-dlp --write-thumbnail <url>] Download the video thumbnail
# @doc [yt-dlp --write-description <url>] Save the video description to a file
# @doc [yt-dlp --write-info-json <url>] Save full video metadata as JSON
# @doc [yt-dlp -o "%(title)s [%(id)s].%(ext)s" <url>] Custom output filename template
# @doc [yt-dlp -o "~/Downloads/%(title)s.%(ext)s" <url>] Download to a specific folder
# @doc [yt-dlp -a list.txt] Download all URLs listed in a text file
# @doc [yt-dlp --yes-playlist <url>] Download the whole playlist even if a video URL was given
# @doc [yt-dlp --playlist-items 1-5 <url>] Download only playlist items 1 to 5
# @doc [yt-dlp --flat-playlist --print title <url>] List playlist entries without downloading
# @doc [yt-dlp --download-archive done.txt <url>] Skip videos already downloaded (tracked in done.txt)
# @doc [yt-dlp --cookies-from-browser safari <url>] Use browser cookies for age-restricted/private videos
# @doc [yt-dlp --cookies-from-browser chrome <url>] Use Chrome cookies for authenticated downloads
# @doc [yt-dlp --limit-rate 2M <url>] Throttle download speed to 2 MB/s
# @doc [yt-dlp --concurrent-fragments 4 <url>] Download 4 fragments in parallel (faster for DASH)
# @doc [yt-dlp --no-playlist <url>] Download only the video, ignore playlist if URL contains one
# @doc [yt-dlp --merge-output-format mkv <url>] Merge video+audio into MKV container
# @doc [yt-dlp --embed-metadata --embed-chapters <url>] Embed metadata and chapter marks
# @doc [yt-dlp --sponsorblock-remove sponsor <url>] Auto-remove sponsor segments via SponsorBlock
# @doc [yt-dlp --sub-langs all --write-subs <url>] Download all available subtitles
# @doc [yt-dlp --dateafter 20240101 <url>] Download only videos published after a date
# @doc [yt-dlp --match-filter "duration < 600" <url>] Download only videos shorter than 10 minutes
# @doc [yt-dlp -J <url>] Print video metadata as JSON without downloading
# @doc [yt-dlp --simulate <url>] Show what would be downloaded without downloading
# @doc [yt-dlp -U] Update yt-dlp to the latest version
# @doc [yt-dlp --help] Show full help and all options

# @doc Show help for yt-dlp commands
alias ytdlphelp='dothelp yt-dlp.zsh'
