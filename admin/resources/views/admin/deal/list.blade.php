@extends('admin.layout.app')
@section('title','Deals')
@section('content')
<div class="container mt-4">
    <div class="row">
        <div class="col-xl-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between">
                    Deal List
                    <a href="{{route('admin.deal.add')}}" class="btn btn-primary btn-sm">Add Deal</a>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table small">
                            <thead class="table-light">
                                <tr>           
                                    <th>Created By</th> 
                                    <th>Thumbnail</th>          
                                    <th>Title</th>
                                    <th>Price</th>
                                    <th>Deal Price</th>
                                    <th>Required Members</th>
                                    <th>Joined Members</th>
                                    <th>status</th>
                                    <th>Started At</th>
                                    <th>Ended At</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($data as $item)
                                <tr>
                                    <td>{{ ucFirst($item->created_by) }}</td>
                                    <td><img class="img-fluid" src="{{ asset($item->image_url) }}" width="120"></td>
                                    <td>{{ $item->title }}</td>
                                    <td>{{ $item->price ?? 0 }}</td>
                                    <td>{{ $item->deal_price ?? 0 }}</td>
                                    <td>{{ $item->required_members ?? 0 }}</td>
                                    <td>{{ $item->joined_members ?? 0 }}</td>
                                    <td><b>{{ ucFirst($item->status) }}</b></td>
                                    <td>{{ \Carbon\Carbon::parse($item->start_at)->format('d/m/Y')}}</td>
                                    <td>{{ \Carbon\Carbon::parse($item->end_at)->format('d/m/Y')}}</td>
                                    <td>
                                        <div class="d-flex">
                                            <a href="{{route('admin.deal.edit',$item->id)}}" class="btn btn-sm btn-primary me-3" >Edit</a>
                                            <form action="{{ route('admin.deal.destroy',['id' => $item->id]) }}" method="POST"
                                                    class="d-inline delete-form"
                                                    data-id="{{ $item->id }}">
                                                    @csrf
                                                    @method('DELETE')
                                                    <button type="submit" class="btn btn-sm btn-danger">Delete</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                        <div class="d-flex justify-content-center">
                            {{$data->links()}}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection()
