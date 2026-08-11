@extends('admin.adminlayout.master')

@section('title', 'FAQ | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-question-circle" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">General Settings</p>
                <h1 class="h3 mb-1">FAQ</h1>
                <p class="text-muted mb-0">Manage frequently asked questions.</p>
            </div>
        </div>
    </div>

    <section class="panel mt-3">

<div class="panel-header">
    <div>
        <h2 class="h5 mb-1 section-title">
            <i class="bi bi-table" aria-hidden="true"></i>
            <span>FAQ List</span>
        </h2>
        <p class="text-muted mb-0">All frequently asked questions.</p>
    </div>
    <button class="btn btn-primary btn-sm" type="button" data-bs-toggle="modal" data-bs-target="#addFaqModal">
        <i class="bi bi-plus-circle" aria-hidden="true"></i> Add FAQ
    </button>
</div>

        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead>
                <tr>
                    <th scope="col">Type</th>
                    <th scope="col">Question</th>
                    <th scope="col">Position</th>
                    <th scope="col">Status</th>
                </tr>
                </thead>
                <tbody>

                @forelse($faqs as $faq)
                    <tr>
                        <td>{{ $faq->type }}</td>
                        <td class="fw-semibold">{{ $faq->question }}</td>
                        <td>{{ $faq->position }}</td>
                        <td>
                            @if($faq->status == 'ACTIVE')
                                <span class="badge text-bg-success">Active</span>
                            @else
                                <span class="badge text-bg-secondary">Inactive</span>
                            @endif
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="4" class="text-center text-muted py-4">No FAQs found.</td>
                    </tr>
                @endforelse

                </tbody>
            </table>
        </div>

    </section>

<div class="modal fade" id="addFaqModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">

            <form method="POST" action="{{ route('admin.faq.store') }}">
                @csrf

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-question-circle" aria-hidden="true"></i> Add New FAQ
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">

                    <div class="mb-3">
                        <label class="form-label">Type</label>
                        <select name="type" class="form-select" required>
                            <option value="USER">User</option>
                            <option value="DRIVER">Driver</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Question</label>
                        <input type="text" name="question" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Answer</label>
                        <textarea name="answer" class="form-control" rows="3" required></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Position</label>
                        <input type="number" name="position" class="form-control" value="0">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select" required>
                            <option value="ACTIVE">Active</option>
                            <option value="INACTIVE">Inactive</option>
                        </select>
                    </div>

                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Add FAQ</button>
                </div>

            </form>

        </div>
    </div>
</div>

@endsection