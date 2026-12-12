<body>
    <div class="content">
        <!-- Yahan page ka saara content jaayega -->
    </div>

    <div class="footer text-center p-3 mt-2">
        <h6 class="mb-0">© 2025 Developed by Me</h6>
    </div>
</body>

<style>
    /* Flex setup for sticky footer */
    body {
        display: flex;
        flex-direction: column;
        min-height: 100vh; /* poora viewport height */
        margin: 0;
    }
    .content {
        flex: 1; /* footer ko bottom tak push karega */
    }

    /* Footer styling */
    .footer {
        background: linear-gradient(90deg, #00c6ff, #00796b);
        color: #fff;
        font-weight: 500;
        font-family: 'Roboto', sans-serif;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    @media (max-width: 768px) {
        .footer {
            font-size: 0.9rem;
            padding: 12px 5px;
        }
    }
</style>
