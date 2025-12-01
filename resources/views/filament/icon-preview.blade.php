@if($url)
    <div class="flex items-center space-x-2">
        <img src="{{ asset('storage/' . $url) }}" class="w-6 h-6 object-contain rounded">
        <span>{{ basename($url) }}</span>
    </div>
@endif
