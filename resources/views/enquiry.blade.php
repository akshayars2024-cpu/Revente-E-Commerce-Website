@extends('layout.master')

@section('title', 'Enquiry List')

@section('content')
<div class="rv-enquiry-page">
  <h1 class="rv-pd-heading">Enquiry List</h1>
<div class="rv-table-scroll">
  <table class="rv-enquiry-table">
    <thead>
      <tr>
        <th>#</th>
        <th>Product</th>
        <th>Sender</th>
        <th>Message</th>
        <th>Status</th>
        <th>Date</th>
      </tr>
    </thead>
    <tbody>
@forelse($enquiries as $index => $enquiry)
  <tr>
    <td data-label="#">{{ $index + 1 }}</td>
    <td data-label="Product">
      @if($enquiry->product_image)
        <img src="{{ asset('storage/' . $enquiry->product_image) }}" width="50" alt="{{ $enquiry->product_name }}">
      @endif
      {{ $enquiry->product_name }}
    </td>
    <td data-label="Sender">{{ $enquiry->sender_name }}</td>
    <td data-label="Message">{{ $enquiry->message }}</td>
    <td data-label="Status">{{ ucfirst(strtolower($enquiry->status)) }}</td>
    <td data-label="Date">{{ \Carbon\Carbon::parse($enquiry->created_at)->format('d M Y, h:i A') }}</td>
  </tr>
@empty
  <tr><td colspan="6">No enquiries yet.</td></tr>
@endforelse
    </tbody>
  </table>
  </div>
</div>

@include('layout.footer')
@endsection