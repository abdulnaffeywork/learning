import React, { useCallback, useEffect, useState } from "react";
import "./App.css";

// Calls the API and measures how long it took
async function callApi(url, options = {}) {
  const method = options.method || "GET";
  const start = performance.now();
  try {
    const res = await fetch(url, options);
    const text = await res.text();
    let body;
    try {
      body = JSON.parse(text);
    } catch (e) {
      body = text;
    }
    return { url, method, ok: res.ok, status: res.status, ms: Math.round(performance.now() - start), body };
  } catch (err) {
    return { url, method, ok: false, status: 0, ms: Math.round(performance.now() - start), body: { error: err.message } };
  }
}

function StatusCard({ title, subtitle, up, lines }) {
  return (
    <div className={`card ${up ? "up" : "down"}`}>
      <div className="card-head">
        <span className="dot" />
        <h3>{title}</h3>
        <span className="badge">{up ? "UP" : "DOWN"}</span>
      </div>
      <p className="subtitle">{subtitle}</p>
      {lines.map((l) => (
        <p key={l} className="line">{l}</p>
      ))}
    </div>
  );
}

function App() {
  const [hello, setHello] = useState("");
  const [api, setApi] = useState(null);
  const [db, setDb] = useState(null);
  const [checkedAt, setCheckedAt] = useState("");
  const [messages, setMessages] = useState([]);
  const [text, setText] = useState("");
  const [error, setError] = useState("");
  const [sending, setSending] = useState(false);
  const [last, setLast] = useState(null);

  const checkStatus = useCallback(async () => {
    const [a, d] = await Promise.all([callApi("/api/health"), callApi("/api/db-check")]);
    setApi(a);
    setDb(d);
    setLast(d);
    setCheckedAt(new Date().toLocaleTimeString());
  }, []);

  const loadMessages = useCallback(async () => {
    const r = await callApi("/api/messages");
    if (r.ok && Array.isArray(r.body)) setMessages(r.body);
  }, []);

  useEffect(() => {
    callApi("/api/").then((r) => setHello(r.ok ? r.body.message : "API not reachable"));
    checkStatus();
    loadMessages();
    const timer = setInterval(checkStatus, 10000); // auto-refresh every 10 s
    return () => clearInterval(timer);
  }, [checkStatus, loadMessages]);

  async function save(e) {
    e.preventDefault();
    setError("");
    setSending(true);
    const r = await callApi("/api/messages", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ text }),
    });
    setLast(r);
    setSending(false);
    if (r.ok) {
      setText("");
      loadMessages();
    } else {
      setError((r.body && r.body.error) || `Error ${r.status}`);
    }
  }

  return (
    <div className="page">
      <header>
        <h1>Docker 3-Tier App</h1>
        <p className="hello">{hello || "Loading..."}</p>
      </header>

      <section>
        <div className="section-head">
          <h2>System Status</h2>
          <button onClick={checkStatus}>Refresh</button>
        </div>
        <div className="cards">
          <StatusCard title="Frontend" subtitle="nginx" up={true} lines={["Serving this page"]} />
          <StatusCard
            title="API"
            subtitle="Node.js + Express"
            up={api ? api.ok : false}
            lines={api ? [`HTTP ${api.status || "no response"}`, `${api.ms} ms`] : ["Checking..."]}
          />
          <StatusCard
            title="Database"
            subtitle="MariaDB"
            up={db ? db.ok : false}
            lines={
              db
                ? db.ok
                  ? [`Version ${db.body.version}`, `Query ${db.body.latencyMs} ms`]
                  : [`HTTP ${db.status || "no response"}`, (db.body && db.body.error) || "Unavailable"]
                : ["Checking..."]
            }
          />
        </div>
        <p className="muted">Auto-refreshes every 10 seconds{checkedAt && ` · last check ${checkedAt}`}</p>
      </section>

      <section>
        <h2>Messages</h2>
        <p className="muted">Saved in the database. They survive container restarts thanks to the volume.</p>
        <form className="msg-form" onSubmit={save}>
          <input
            value={text}
            onChange={(e) => setText(e.target.value)}
            placeholder="Type a message..."
            maxLength={280}
          />
          <button type="submit" disabled={sending}>{sending ? "Saving..." : "Save"}</button>
        </form>
        {error && <p className="error">{error}</p>}
        <ul className="messages">
          {messages.length === 0 && <li className="muted">No messages yet</li>}
          {messages.map((m) => (
            <li key={m.id}>
              <span>{m.text}</span>
              <time>{new Date(m.created_at).toLocaleString()}</time>
            </li>
          ))}
        </ul>
      </section>

      <section>
        <h2>Last Response</h2>
        {last ? (
          <>
            <p className="meta">
              <strong>{last.method}</strong> {last.url} · HTTP {last.status || "none"} · {last.ms} ms
            </p>
            <pre>{JSON.stringify(last.body, null, 2)}</pre>
          </>
        ) : (
          <p className="muted">No requests yet</p>
        )}
      </section>
    </div>
  );
}

export default App;
