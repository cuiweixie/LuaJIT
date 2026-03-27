-- Regression: pointer difference must not be truncated to int32_t on 64-bit.
-- Uses synthetic addresses so the byte difference exceeds INT32_MAX; no large
-- allocation is required.

local ffi = require("ffi")

if not ffi.abi("64bit") then
  print("skip carith_ptrdiff (not 64-bit)")
  os.exit(0)
end

local base = 0x700000000000ULL
local p0 = ffi.cast("char *", base)
local p1 = ffi.cast("char *", base + 0x80000001ULL)
local d = p1 - p0
local want = 0x80000001
if d ~= want then
  error(string.format("pointer difference truncated: got %s want %s",
    tostring(d), tostring(want)))
end

print("ok carith_ptrdiff")
