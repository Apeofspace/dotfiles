function Linemode:size_perm_mtime()
	local perm = self:permissions()
	local size = self:size()
	local mtime = self:mtime()

	return string.format("%s  %s  %s", size, perm, mtime)
end
