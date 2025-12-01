@php
    use Illuminate\Support\Facades\Storage;

    $icons = collect(Storage::disk('public')->files('features'))
        ->map(fn($file) => asset("storage/{$file}"))
        ->toArray();
@endphp

<div class="grid grid-cols-4 gap-2">
    @foreach($icons as $iconUrl)
        <div class="cursor-pointer border rounded p-1 flex justify-center items-center relative">
            <img src="{{ $iconUrl }}" class="max-w-full max-h-16 object-contain"
                 onclick="openIconModal('{{ $iconUrl }}'); $wire.set('{{ $getStatePath() }}', '{{ $iconUrl }}')">
        </div>
    @endforeach
</div>

<!-- Modal -->
<div id="iconModal" class="hidden fixed inset-0 bg-black bg-opacity-70 flex items-center justify-center z-50">
    <span class="absolute top-4 right-6 text-white text-3xl cursor-pointer" onclick="closeIconModal()">×</span>
    <img id="modalIcon" class="max-h-full max-w-full" src="">
</div>

<script>
    function openIconModal(url) {
        document.getElementById('modalIcon').src = url;
        document.getElementById('iconModal').classList.remove('hidden');
    }
    function closeIconModal() {
        document.getElementById('iconModal').classList.add('hidden');
    }
</script>
