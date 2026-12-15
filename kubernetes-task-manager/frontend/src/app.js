// All requests go to /api/*, which nginx proxies to the backend Service.
const API = "/api";
const STATUSES = ["Pending", "In Progress", "Completed"];
let tasks = [];
let filter = "All";
let editingId = null;

const $ = (id) => document.getElementById(id);

async function api(path, options = {}) {
  const res = await fetch(API + path, {
    headers: { "Content-Type": "application/json" },
    ...options,
  });
  const pod = res.headers.get("X-Served-By");
  if (pod) $("podName").textContent = pod;
  if (res.status === 204) return null;
  const body = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(body.error || `Request failed (${res.status})`);
  return body;
}

function showError(msg) {
  const el = $("error");
  el.textContent = msg || "";
  el.hidden = !msg;
}

function escapeHtml(s) {
  return String(s).replace(/[&<>"']/g, (c) =>
    ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
}

async function refresh() {
  try {
    const [list, stats] = await Promise.all([api("/tasks"), api("/stats")]);
    tasks = list.tasks;
    $("statTotal").textContent = stats.Total;
    $("statPending").textContent = stats["Pending"];
    $("statProgress").textContent = stats["In Progress"];
    $("statDone").textContent = stats["Completed"];
    render();
    showError("");
  } catch (e) {
    showError("Cannot reach backend: " + e.message);
  }
}

function render() {
  const visible = tasks.filter((t) => filter === "All" || t.status === filter);
  $("empty").hidden = visible.length > 0;
  $("taskList").innerHTML = visible.map((t) => (t.id === editingId ? editRow(t) : viewRow(t))).join("");
}

function statusSelect(t) {
  return `<select data-action="status" data-id="${t.id}">
    ${STATUSES.map((s) => `<option ${s === t.status ? "selected" : ""}>${s}</option>`).join("")}
  </select>`;
}

function viewRow(t) {
  return `<li class="task" data-status="${escapeHtml(t.status)}">
    <div>
      <div class="task-title">${escapeHtml(t.title)}</div>
      ${t.description ? `<div class="task-desc">${escapeHtml(t.description)}</div>` : ""}
      <div class="task-meta">#${t.id} · updated ${new Date(t.updated_at).toLocaleString()}</div>
    </div>
    <div class="task-actions">
      ${statusSelect(t)}
      <button class="btn small" data-action="edit" data-id="${t.id}">Edit</button>
      <button class="btn small danger" data-action="delete" data-id="${t.id}">Delete</button>
    </div>
  </li>`;
}

function editRow(t) {
  return `<li class="task" data-status="${escapeHtml(t.status)}">
    <div class="task-edit">
      <input id="editTitle" value="${escapeHtml(t.title)}" maxlength="200" />
      <input id="editDesc" value="${escapeHtml(t.description)}" placeholder="Description" />
    </div>
    <div class="task-actions">
      <button class="btn small primary" data-action="save" data-id="${t.id}">Save</button>
      <button class="btn small" data-action="cancel">Cancel</button>
    </div>
  </li>`;
}

$("createForm").addEventListener("submit", async (e) => {
  e.preventDefault();
  try {
    await api("/tasks", {
      method: "POST",
      body: JSON.stringify({ title: $("title").value, description: $("description").value }),
    });
    e.target.reset();
    await refresh();
  } catch (err) {
    showError(err.message);
  }
});

$("taskList").addEventListener("click", async (e) => {
  const btn = e.target.closest("button[data-action]");
  if (!btn) return;
  const id = Number(btn.dataset.id);
  try {
    switch (btn.dataset.action) {
      case "edit": editingId = id; render(); return;
      case "cancel": editingId = null; render(); return;
      case "save":
        await api(`/tasks/${id}`, {
          method: "PUT",
          body: JSON.stringify({ title: $("editTitle").value, description: $("editDesc").value }),
        });
        editingId = null;
        break;
      case "delete":
        if (!confirm("Delete this task?")) return;
        await api(`/tasks/${id}`, { method: "DELETE" });
        break;
    }
    await refresh();
  } catch (err) {
    showError(err.message);
  }
});

$("taskList").addEventListener("change", async (e) => {
  if (e.target.dataset.action !== "status") return;
  try {
    await api(`/tasks/${e.target.dataset.id}`, {
      method: "PUT",
      body: JSON.stringify({ status: e.target.value }),
    });
    await refresh();
  } catch (err) {
    showError(err.message);
  }
});

$("filters").addEventListener("click", (e) => {
  const chip = e.target.closest(".chip");
  if (!chip) return;
  filter = chip.dataset.filter;
  document.querySelectorAll(".chip").forEach((c) => c.classList.toggle("active", c === chip));
  render();
});

refresh();
