/* Click-to-sort for results tables (v1.6).
   Any <table class="sortable"> gets clickable headers: first click sorts
   ascending, the next reverses. Sorting happens in the browser on the rows
   already on the page; nothing is re-fetched.

   Per column, <th data-sort-type="...">:
     text  (default) A–Z, ignoring case and accents, numbers in natural order
     num   numeric
   A cell may carry data-sort="..." to sort by something other than its text
   (Call No. uses this so CD-999 sorts before CD-1000).
   Blank cells always go last, whichever direction. */
(function () {
    "use strict";
    var collator = new Intl.Collator(undefined, { sensitivity: "base", numeric: true });

    function cellKey(cell) {
        if (!cell) return "";
        var key = cell.hasAttribute("data-sort") ? cell.getAttribute("data-sort") : cell.textContent;
        key = key.trim();
        return key === "—" ? "" : key;
    }

    function compare(a, b, type) {
        if (type === "num") return parseFloat(a) - parseFloat(b);
        return collator.compare(a, b);
    }

    function sortBy(table, th, col) {
        var type = th.getAttribute("data-sort-type") || "text";
        var asc = th.getAttribute("aria-sort") !== "ascending";
        var tbody = table.tBodies[0];
        var rows = Array.prototype.slice.call(tbody.rows).map(function (row, i) {
            return { row: row, key: cellKey(row.cells[col]), i: i };
        });
        rows.sort(function (x, y) {
            var xb = x.key === "", yb = y.key === "";
            if (xb || yb) return xb === yb ? x.i - y.i : (xb ? 1 : -1);
            var c = compare(x.key, y.key, type);
            if (c === 0) return x.i - y.i;          // stable
            return asc ? c : -c;
        });
        rows.forEach(function (r) { tbody.appendChild(r.row); });

        Array.prototype.forEach.call(table.tHead.rows[0].cells, function (h) {
            h.removeAttribute("aria-sort");
        });
        th.setAttribute("aria-sort", asc ? "ascending" : "descending");
    }

    function init(table) {
        if (!table.tHead || !table.tBodies.length) return;
        Array.prototype.forEach.call(table.tHead.rows[0].cells, function (th, col) {
            th.classList.add("sort-header");
            th.tabIndex = 0;
            th.title = "Sort by " + th.textContent.trim();
            th.addEventListener("click", function () { sortBy(table, th, col); });
            th.addEventListener("keydown", function (e) {
                if (e.key === "Enter" || e.key === " ") { e.preventDefault(); sortBy(table, th, col); }
            });
        });
    }

    document.addEventListener("DOMContentLoaded", function () {
        Array.prototype.forEach.call(document.querySelectorAll("table.sortable"), init);
    });
})();
