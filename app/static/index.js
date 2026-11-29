let currentMode = "read";

        const modeReadBtn = document.getElementById("mode-read-btn");
        const modeWriteBtn = document.getElementById("mode-write-btn");
        const writeValueGroup = document.getElementById("write-value-group");
        const buttonText = document.getElementById("button-text");
        const form = document.getElementById("plc-form");
        const dtype = document.getElementById("dtype");
        const bitGroup = document.getElementById("bit-group");
        const datatypeGroup = document.getElementById("type-group");
        const statusDisplay = document.getElementById("status");
        const valueDisplay = document.getElementById("value-display");
        const actionButton = document.getElementById("action-button");

        // Toggle Read / Write mode
        modeReadBtn.addEventListener("click", () => {
            currentMode = "read";
            modeReadBtn.classList.add("active");
            modeWriteBtn.classList.remove("active");
            writeValueGroup.classList.add("hidden");
            buttonText.textContent = "Read Tag Value";
        });

        modeWriteBtn.addEventListener("click", () => {
            currentMode = "write";
            modeWriteBtn.classList.add("active");
            modeReadBtn.classList.remove("active");
            writeValueGroup.classList.remove("hidden");
            buttonText.textContent = "Write Tag Value";
        });

        dtype.addEventListener("change", function () {
            const isBool = dtype.value === "bool";
            if (isBool) {
                bitGroup.classList.remove("hidden");
                datatypeGroup.style.gridColumn = "span 1";
            } else {
                bitGroup.classList.add("hidden");
                datatypeGroup.style.gridColumn = "1 / -1";
            }
        });

        form.addEventListener("submit", async function (event) {
            event.preventDefault();
            const ip = document.getElementById("ip").value.trim();
            const db = document.getElementById("db").value;
            const offset = document.getElementById("offset").value;
            const bit = document.getElementById("bit").value;
            const writeVal = document.getElementById("write-val").value;

            statusDisplay.textContent = currentMode === "read" ? "Reading..." : "Writing...";
            valueDisplay.textContent = "--";
            actionButton.disabled = true;

            try {
                let endpoint = currentMode === "read" ? "/read" : "/write";
                let params = new URLSearchParams({ ip, db, offset, dtype: dtype.value, bit });
                
                if (currentMode === "write") {
                    params.append("value", writeVal);
                }

               const response = await fetch(`${endpoint}?` + params.toString(), {
    method: currentMode === "write" ? "POST" : "GET"
});
                const data = await response.json();
                
                statusDisplay.textContent = data.status ?? "Complete";
                valueDisplay.textContent = data.value ?? "--";
            } catch (error) {
                statusDisplay.textContent = "Operation Failed";
                valueDisplay.textContent = "--";
                console.error("PLC error:", error);
            } finally {
                actionButton.disabled = false;
            }
        });
