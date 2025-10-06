@extends('admin.layout.app')
@section('title','Deals')
@section('content')
<div class="container mt-4">
    <div class="row">
        <div class="col-xl-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between">
                    Edit Deal
                </div>
                <!-- Add Deal Form -->
                <div class="card-body border-bottom">
                        <form action="{{ route('admin.deal.update') }}" method="POST" enctype="multipart/form-data">
                            @csrf
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <label class="form-label">Title</label>
                                    <input type="text" name="title" class="form-control" value="{{$data->title}}" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Price</label>
                                    <input type="number" name="price" step="0.01" class="form-control" value="{{$data->price}}" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Deal Price</label>
                                    <input type="number" name="deal_price" step="0.01" class="form-control" value="{{$data->deal_price}}" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Required Members</label>
                                    <input type="number" name="required_members" class="form-control" value="{{$data->required_members}}" required>
                                </div>
                                <div class="col-md-12">
                                    <label class="form-label">Description</label>
                                    <textarea name="description" class="form-control" required rows="5">{{$data->description}}</textarea>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Start At</label>
                                    <input type="date" name="start_at" class="form-control" value="{{$data->start_at}}" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">End At</label>
                                    <input type="date" name="end_at" class="form-control" value="{{$data->end_at}}" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Status</label>
                                    <select name="status" class="form-control">
                                        <option value="{{$data->status}}" hidden>{{ucFirst($data->status)}}</option>
                                        <option value="draft">Draft</option>
                                        <option value="filled">Filled</option>
                                        <option value="closed">Closed</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Image Url</label>
                                    <input type="text" name="image_url" class="form-control mb-3">
                                    <img src="{{asset($data->image_url)}}" class="img-fluid">
                                </div>
                                <div class="col-12 mt-5">
                                    <input type="hidden" name="id" value="{{$data->id}}">
                                    <button type="submit" class="btn btn-primary">Edit Deal</button>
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
