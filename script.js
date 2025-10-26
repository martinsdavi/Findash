// Authentication and navigation management

// Check if user is logged in
function isAuthenticated() {
  return localStorage.getItem("userAuthenticated") === "true"
}

// Login function
function login(username, password) {
  // Simple validation (in production, this would be a real API call)
  if (username && password) {
    // Store authentication state
    localStorage.setItem("userAuthenticated", "true")
    localStorage.setItem("username", username)
    localStorage.setItem("loginTime", new Date().toISOString())

    console.log("[v0] User logged in successfully:", username)
    return true
  }
  return false
}

// Logout function
function logout() {
  localStorage.removeItem("userAuthenticated")
  localStorage.removeItem("username")
  localStorage.removeItem("loginTime")
  console.log("[v0] User logged out")
  window.location.href = "login.html"
}

// Handle login form submission
function handleLogin(event) {
  event.preventDefault()

  const username = document.getElementById("username").value
  const password = document.getElementById("password").value
  const errorMessage = document.getElementById("error-message")

  console.log("[v0] Login attempt for user:", username)

  if (!username || !password) {
    errorMessage.textContent = "Por favor, preencha todos os campos"
    errorMessage.classList.remove("hidden")
    return
  }

  if (login(username, password)) {
    console.log("[v0] Redirecting to dashboard")
    window.location.href = "dashboard.html"
  } else {
    errorMessage.textContent = "Credenciais inválidas"
    errorMessage.classList.remove("hidden")
  }
}

// Toggle search focus
function toggleSearch() {
  const searchInput = document.getElementById("search-input")
  if (searchInput) {
    searchInput.focus()
  }
}

// Search functionality for transactions page
function initializeSearch() {
  const searchInput = document.getElementById("search-input")
  if (!searchInput) return

  searchInput.addEventListener("input", (e) => {
    const searchTerm = e.target.value.toLowerCase()
    const currentPage = window.location.pathname.split("/").pop()

    if (currentPage === "transacoes.html") {
      searchTransactions(searchTerm)
    } else {
      // Generic search for other pages
      performGenericSearch(searchTerm)
    }
  })
}

// Search transactions
function searchTransactions(searchTerm) {
  const rows = document.querySelectorAll(".transaction-row")

  rows.forEach((row) => {
    const name = row.getAttribute("data-name").toLowerCase()
    const category = row.getAttribute("data-category").toLowerCase()
    const type = row.getAttribute("data-type").toLowerCase()

    if (name.includes(searchTerm) || category.includes(searchTerm) || type.includes(searchTerm)) {
      row.style.display = ""
    } else {
      row.style.display = "none"
    }
  })
}

// Generic search for other pages
function performGenericSearch(searchTerm) {
  // This can be expanded based on page content
  console.log("[v0] Searching for:", searchTerm)
}

// Update checkDashboardAuth to work for all protected pages
function checkDashboardAuth() {
  const currentPage = window.location.pathname.split("/").pop()
  const protectedPages = ["dashboard.html", "objetivos.html", "transacoes.html", "analise-receita.html"]

  if (protectedPages.includes(currentPage)) {
    if (!isAuthenticated()) {
      window.location.href = "login.html"
    } else {
      const username = localStorage.getItem("username")

      // Update user info in all pages
      const userNameElement = document.getElementById("user-name")
      if (userNameElement && username) {
        userNameElement.textContent = username
      }
    }
  }
}

// Initialize page based on current location
document.addEventListener("DOMContentLoaded", () => {
  const currentPage = window.location.pathname.split("/").pop()

  // Check authentication for all pages except login
  if (currentPage !== "login.html" && currentPage !== "") {
    checkDashboardAuth()
  } else if (currentPage === "login.html") {
    // If already logged in, redirect to dashboard
    if (isAuthenticated()) {
      window.location.href = "dashboard.html"
    }
  }

  // Initialize search functionality
  initializeSearch()
})
