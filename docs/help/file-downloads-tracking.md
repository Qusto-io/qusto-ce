# File downloads

Turn on **file downloads** in the tracking settings. Clicks on links to downloadable files are
sent as `File Download` with the property `url`.

Tracked extensions: pdf, xlsx, docx, txt, rtf, csv, exe, key, pps, ppt, pptx, 7z, pkg, rar,
gz, zip, avi, mov, mp4, mpeg, wmv, midi, mp3, wav, wma, dmg. To use your own list:

```js
qusto.init({ fileDownloads: { fileExtensions: ['pdf', 'zip'] } })
```
