
@include('admin.header')
<link rel="stylesheet" href="{{ asset('css/style.css') }}">
<h1 class="text-center">Add services to About us Page</h1>

<a href="{{ route('admin.cards.create') }}" class="btn btn-primary" style="margin-left: 100px; margin-right: 100px;">Add New Card</a>

<div class="btn-container-services" style="margin-left:400px;">
    <a href="javascript:void(0);" onclick="filterCards('digital')" class="pricing-button" data-aos="fade-right" data-aos-duration="1000">Digital Media</a>
    <a href="javascript:void(0);" onclick="filterCards('print')" class="pricing-button" data-aos="fade-right" data-aos-duration="1000">Print Media</a>
</div>

<div class="custom-card-container">
    @foreach ($cards as $card)
        <div class="custom-card1" data-category="{{ $card->category }}" data-aos="fade-up" data-aos-duration="700">
            <div class="custom-card-header">
                <div class="custom-card-icon">
                    <img src="{{ asset($card->image) }}" alt="{{ $card->title }}">
                </div>
            </div>
            <h1 class="custom-card-heading text-light">{{ $card->title }}</h1>
            <p class="custom-card-description text-light">{{ $card->description }}</p>
            <div class="custom-card-footer">
                <form action="{{ route('admin.cards.destroy', $card->id) }}" method="POST" class="d-inline">
                    @csrf
                    @method('DELETE')
                    <button type="submit" class="btn sm-btn btn-warning m-3">Del</button>
                </form>
                <a href="{{ route('admin.cards.edit', $card->id) }}" class="btn btn-sm btn-primary">Edit</a>
            </div>
        </div>
    @endforeach
</div>

<script>
    function filterCards(category) {
        document.querySelectorAll('.custom-card1').forEach(function (card) {
            card.style.display = card.getAttribute('data-category') === category ? 'block' : 'none';
        });
    }
    
    // Show all cards by default
    filterCards('digital');
</script>

<script>
    document.querySelectorAll('.close-btn').forEach(button => {
        button.addEventListener('click', function() {
            const alertDiv = button.parentElement;
            alertDiv.style.opacity = '0';
            setTimeout(() => alertDiv.remove(), 2000);
        });
    });
</script>

@include('admin.footer')
