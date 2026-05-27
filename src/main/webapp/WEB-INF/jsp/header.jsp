<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<link href="https://cdn.jsdelivr.net/npm/tailwindcss@3.4.0/dist/tailwind.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/base.css">
<script src="js/ui-utils.js" defer></script>
<header class="bg-white dark:bg-gray-800 shadow-md fixed w-full top-0 z-10">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex items-center justify-between h-16">
    <a href="${pageContext.request.contextPath}/" class="flex items-center space-x-2 text-xl font-semibold text-gray-800 dark:text-white">
      <i class="fas fa-seedling"></i><span>AGRI TRADE</span>
    </a>
    <nav class="flex space-x-4">
      <c:choose>
        <c:when test="${not empty sessionScope.user}">
          <c:choose>
            <c:when test="${sessionScope.user.role == 'ADMIN'}">
              <a href="admin_dashboard" class="text-gray-600 dark:text-gray-200 hover:text-primary">Admin Dashboard</a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'FARMER'}">
              <a href="farmer_dashboard" class="text-gray-600 dark:text-gray-200 hover:text-primary">Farmer Dashboard</a>
            </c:when>
            <c:when test="${sessionScope.user.role == 'BUYER'}">
              <a href="buyer_dashboard" class="text-gray-600 dark:text-gray-200 hover:text-primary">Buyer Dashboard</a>
            </c:when>
          </c:choose>
          <a href="logout" class="text-gray-600 dark:text-gray-200 hover:text-primary">Logout</a>
        </c:when>
        <c:otherwise>
          <a href="login" class="text-gray-600 dark:text-gray-200 hover:text-primary">Login</a>
          <a href="register" class="text-gray-600 dark:text-gray-200 hover:text-primary">Register</a>
        </c:otherwise>
      </c:choose>
      <button id="themeToggle" class="focus:outline-none">
        <i class="fas fa-moon"></i>
      </button>
    </nav>
  </div>
</header>
<div class="pt-20"></div>
