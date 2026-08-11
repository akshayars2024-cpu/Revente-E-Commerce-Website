</div>

        </main>

        <!-- Footer -->
        <footer class="admin-footer">

            <div class="container-fluid px-3 px-lg-4">

                <span>
                    &copy; {{ date('Y') }} adminRevente
                </span>

            </div>

        </footer>

    </div>
    <!-- closes .admin-main -->

</div>
<!-- closes .admin-shell -->

<!-- JS -->
<script src="{{ asset('assets/js/bootstrap.bundle.min.js') }}"></script>
<script>
    window.adminReventeUser = {
        name: @json(auth()->user()->name ?? 'Admin'),
        workspace: "Active Workspace",
        avatar: @json(auth()->user() && auth()->user()->user_profile_image
            ? asset(auth()->user()->user_profile_image)
            : asset('assets/images/avatar/avatar-fallback.jpg'))
    };
</script>
<script src="{{ asset('assets/js/main.js') }}"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert2/11.10.5/sweetalert2.all.min.js"></script>
@stack('scripts')

</body>
</html>