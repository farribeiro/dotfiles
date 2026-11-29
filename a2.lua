#!/usr/bin/env lua
-- SPDX-License-Identifier: GPL-2.0
-- Copyright 2023-2024 - Fábio Rodrigues Ribeiro and contributors
require "sai":ca_none()
local aria = "aria2c %s " .. arg[2]
local handlers = {
	["bittorrent"] = function() return aria:format("-V --seed-time=0 --bt-max-peers=0 --enable-dht=true --enable-peer-exchange=true --bt-enable-lpd=true --file-allocation=falloc") end,
	["download"] = function() return aria:format("-x 16 -s 16 -k 1M -c --file-allocation=falloc") end
}
handlers["t"] = handlers["bittorrent"]
handlers["d"] = handlers["download"]
os.execute(handlers[arg[1]]())
