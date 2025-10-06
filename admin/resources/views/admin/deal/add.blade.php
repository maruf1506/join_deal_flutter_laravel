@extends('admin.layout.app')
@section('title','Deals')
@section('content')
<div class="container mt-4">
    <div class="row">
        <div class="col-xl-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between">
                    Add Deal
                </div>
                <!-- Add Deal Form -->
                <div class="card-body border-bottom">
                        <form action="{{ route('admin.deal.store') }}" method="POST" enctype="multipart/form-data">
                            @csrf
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <label class="form-label">Title</label>
                                    <input type="text" name="title" class="form-control" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Price</label>
                                    <input type="number" name="price" step="0.01" class="form-control" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Deal Price</label>
                                    <input type="number" name="deal_price" step="0.01" class="form-control" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Required Members</label>
                                    <input type="number" name="required_members" class="form-control" required>
                                </div>
                                <div class="col-md-12">
                                    <label class="form-label">Description</label>
                                    <textarea name="description" class="form-control" required rows="5"></textarea>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Start At</label>
                                    <input type="date" name="start_at" class="form-control" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">End At</label>
                                    <input type="date" name="end_at" class="form-control" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Image Url</label>
                                    <input type="text" name="image_url" class="form-control">
                                </div>
                                <div class="col-12 mt-5">
                                    <button type="submit" class="btn btn-primary">Add Deal</button>
                                </div>
                            </div>
                        </form>
                    </div>
                <!-- End Add Deal Form -->
            </div>
        </div>
    </div>
</div>

@endsection
