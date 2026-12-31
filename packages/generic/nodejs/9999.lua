#!/bin/upa-lua v1
-- Node.js runtime from the official distribution at https://nodejs.org/dist/.
-- Cross-platform runtime dependency for Node.js based software such as Pi.
local nodejs_dist = require("luaclass.nodejs_dist")

return nodejs_dist.package {
  name = "Node.js",
}
