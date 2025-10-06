<div class="py-6 px-6 text-center">
            <p class="mb-0 fs-4">Design and Developed by <a href="https://wbfix.com" target="_blank" >WBFIX</a></p>
          </div>
        </div>
      </div>
    </div>
  </div>
  <script src="{{asset('/assets/libs/jquery/dist/jquery.min.js')}}"></script>
  <script src="{{asset('/assets/libs/bootstrap/dist/js/bootstrap.bundle.min.js')}}"></script>
  <script src="{{asset('/assets/js/sidebarmenu.js')}}"></script>
  <script src="{{asset('/assets/js/app.min.js')}}"></script>
  <script src="{{asset('/assets/libs/apexcharts/dist/apexcharts.min.js')}}"></script>
  <script src="{{asset('/assets/libs/simplebar/dist/simplebar.js')}}"></script>
  <!-- solar icons -->
  <script src="https://cdn.jsdelivr.net/npm/iconify-icon@1.0.8/dist/iconify-icon.min.js"></script>
  <script>
    document.addEventListener('DOMContentLoaded', function () {
        const deleteForms = document.querySelectorAll('.delete-form');

        deleteForms.forEach(form => {
            form.addEventListener('submit', function (e) {
                e.preventDefault();
                Swal.fire({
                    title: 'Are you sure?',
                    text: "You won't be able to revert this!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#d33',
                    cancelButtonColor: '#6c757d',
                    confirmButtonText: 'Yes, delete it!'
                }).then((result) => {
                    if (result.isConfirmed) {
                        form.submit();
                    }
                });
            });
        });
    });
</script>
</body>

</html>