@php
    use Illuminate\Support\Facades\Storage;

    $icons = collect(Storage::disk('public')->files('features'))
        ->map(fn($file) => asset("storage/{$file}"))
        ->toArray();
@endphp

<div class="mt-2">
    <button type="button" class="px-3 py-1 bg-blue-600 text-white rounded hover:bg-blue-700"
            style="display:inline-block;"
            onclick="openIconModal()">Select Icon
    </button>

    @if ($getState())
        <div class="mt-2">
            <img src="{{ $getState() }}" class="max-h-10 max-w-10 object-contain border rounded">
        </div>
    @endif

    <div id="iconModal" class="hidden fixed inset-0 bg-black bg-opacity-70 flex items-center justify-center z-50">
        <span class="absolute top-4 right-6 text-white text-3xl cursor-pointer" onclick="closeIconModal()">×</span>
        <div class="bg-white p-4 rounded max-h-[80vh] overflow-auto w-3/4">
            <h3 class="text-lg font-semibold mb-2">Select an Icon</h3>
            <div class="grid grid-cols-6 gap-3">
                @foreach($icons as $iconUrl)
                    <div class="cursor-pointer border rounded p-1 flex justify-center items-center"
                         onclick="selectIcon('{{ $iconUrl }}')">
                        <img src="{{ $iconUrl }}" class="max-h-8 max-w-8 object-contain hover:scale-105 transition">
                    </div>
                @endforeach
            </div>
        </div>
    </div>
</div>

<script>
    function openIconModal() {
        document.getElementById('iconModal').classList.remove('hidden');
    }
    function closeIconModal() {
        document.getElementById('iconModal').classList.add('hidden');
    }
    function selectIcon(url) {
        @this.set('{{ $getStatePath() }}', url);
        closeIconModal();
    }
</script>
