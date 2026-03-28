local ok, tprew = pcall(require, "typst-preview")
if not ok then return end
tprew.setup()
