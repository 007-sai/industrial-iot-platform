document.getElementById("login-form").addEventListener("submit", async function(event) {
    event.preventDefault();

    const message = document.getElementById("message");
    message.textContent = "Checking credentials...";

    try {
        const response = await fetch("/login", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                username: document.getElementById("username").value,
                password: document.getElementById("password").value
            })
        });

        const result = await response.json();

        if (response.ok && result.authenticated) {
            window.location.href = "/";
        } else {
            message.textContent = result.detail || "Login failed";
        }
    } catch (error) {
        message.textContent = "Unable to connect to the server.";
    }
});
