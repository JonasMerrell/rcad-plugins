"""A tiny helper for rCAD process plugins written in Python (standard library only).

rCAD starts the program and talks JSON-RPC 2.0 to it over stdin/stdout, one message per line
(protocol rcad-plugin/1, see rCAD's src/plugin_proc.rs and docs/plugins.md). Copy this file into
your plugin, then:

    from rcad_plugin import Plugin
    p = Plugin("My plugin", "1.0.0")

    @p.command("Do it", inputs=[{"name": "size", "kind": "length", "default": 10}])
    def do_it(rcad, inputs):
        rcad.tool("create_sketch", {"plane": "top"})
        return {"message": "done"}

    p.run()

Print debugging to stderr: stdout carries the protocol.
"""

import json
import sys

PROTOCOL = "rcad-plugin/1"


class Rcad:
    """The open document's side of the connection: call rCAD's tools while handling a request."""

    def __init__(self, plugin):
        self._p = plugin

    def tool(self, name, arguments=None):
        """Run one of rCAD's MCP tools on the open document and return its result."""
        return self._p._ask("tools/call", {"name": name, "arguments": arguments or {}})

    def tools(self):
        return self._p._ask("tools/list", {})["tools"]

    def log(self, message):
        self._p._send({"jsonrpc": "2.0", "method": "log", "params": {"message": str(message)}})


class Plugin:
    def __init__(self, name, version):
        self.name, self.version = name, version
        self.commands, self.panels = {}, []
        self._handlers = {}
        self._next = 0

    def command(self, name, description="", inputs=None, toolbar=False):
        def wrap(f):
            self.commands[name] = {"name": name, "description": description, "inputs": inputs or [], "toolbar": toolbar, "fn": f}
            return f
        return wrap

    def panel(self, panel, handler=None):
        """A panel: a dict {id, title, kind: "form", fields, actions} with handler(rcad, action, values),
        or {id, title, kind: "web", url | file}."""
        self.panels.append(panel)
        if handler:
            self._handlers[panel["id"]] = handler

    # ------------------------------------------------------------ the wire

    def _send(self, msg):
        sys.stdout.write(json.dumps(msg) + "\n")
        sys.stdout.flush()

    def _read(self):
        line = sys.stdin.readline()
        if not line:
            sys.exit(0)
        return json.loads(line)

    def _ask(self, method, params):
        self._next += 1
        rid = "py-%d" % self._next
        self._send({"jsonrpc": "2.0", "id": rid, "method": method, "params": params})
        while True:
            msg = self._read()
            if msg.get("id") == rid and "method" not in msg:
                if "error" in msg:
                    raise RuntimeError(msg["error"].get("message", "failed"))
                return msg.get("result")

    def _handle(self, method, params):
        if method == "initialize":
            theirs = params.get("protocol", "")
            if theirs.split("/")[-1].split(".")[0] != PROTOCOL.split("/")[-1]:
                raise RuntimeError("this plugin speaks %s, rCAD %s" % (PROTOCOL, theirs))
            caps = {
                "commands": [{k: v for k, v in c.items() if k != "fn"} for c in self.commands.values()],
                "panels": self.panels,
            }
            return {"protocol": PROTOCOL, "plugin": {"name": self.name, "version": self.version}, "capabilities": caps}
        if method == "command/run":
            c = self.commands.get(params.get("name"))
            if not c:
                raise RuntimeError("no command %r" % params.get("name"))
            return c["fn"](Rcad(self), params.get("inputs", {})) or {}
        if method == "panel/action":
            h = self._handlers.get(params.get("panel"))
            if not h:
                raise RuntimeError("no panel %r" % params.get("panel"))
            return h(Rcad(self), params.get("action"), params.get("values", {})) or {}
        raise RuntimeError("unknown method %s" % method)

    def run(self):
        while True:
            msg = self._read()
            method = msg.get("method")
            if method == "exit":
                return
            if "id" not in msg:
                continue  # other notifications
            try:
                self._send({"jsonrpc": "2.0", "id": msg["id"], "result": self._handle(method, msg.get("params") or {})})
            except Exception as e:  # the error goes back to rCAD, which shows it
                self._send({"jsonrpc": "2.0", "id": msg["id"], "error": {"code": -32000, "message": str(e)}})
