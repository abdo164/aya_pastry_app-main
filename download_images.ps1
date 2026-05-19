$dir = "c:\flutter\apps\project files\ola\aya_pastry_app\assets\pics"
if (!(Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir }

$jobs = @(
  @{url="https://images.unsplash.com/photo-1555507015-0624083231eb?auto=format&fit=crop&w=200&q=80"; file="$dir\logo.png"},
  @{url="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=200&q=80"; file="$dir\avatar.png"},
  @{url="https://images.unsplash.com/photo-1517433670267-08bbd4be890f?auto=format&fit=crop&w=800&q=80"; file="$dir\promo.png"},
  @{url="https://images.unsplash.com/photo-1481391319762-47dff72954d9?auto=format&fit=crop&w=600&q=80"; file="$dir\offer_1.png"},
  @{url="https://images.unsplash.com/photo-1535141192574-5d4897c12636?auto=format&fit=crop&w=600&q=80"; file="$dir\offer_2.png"},
  @{url="https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=600&q=80"; file="$dir\offer_3.png"},
  @{url="https://images.unsplash.com/photo-1569864358642-9d1684040f43?auto=format&fit=crop&w=600&q=80"; file="$dir\offer_4.png"},
  @{url="https://images.unsplash.com/photo-1579372786545-d24232daf58c?auto=format&fit=crop&w=600&q=80"; file="$dir\offer_5.png"},
  @{url="https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=300&q=80"; file="$dir\cat_1.png"},
  @{url="https://images.unsplash.com/photo-1486427944299-d1955d23e34d?auto=format&fit=crop&w=300&q=80"; file="$dir\cat_2.png"},
  @{url="https://images.unsplash.com/photo-1558961363-fa8fdf82db35?auto=format&fit=crop&w=300&q=80"; file="$dir\cat_3.png"},
  @{url="https://images.unsplash.com/photo-1569864358642-9d1684040f43?auto=format&fit=crop&w=300&q=80"; file="$dir\cat_4.png"},
  @{url="https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=300&q=80"; file="$dir\cat_5.png"},
  @{url="https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=300&q=80"; file="$dir\cat_6.png"},
  @{url="https://images.unsplash.com/photo-1540331547168-8b6310f3ed45?auto=format&fit=crop&w=300&q=80"; file="$dir\cat_7.png"},
  @{url="https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=300&q=80"; file="$dir\cat_8.png"},
  @{url="https://images.unsplash.com/photo-1616541823729-00fe0aacd32c?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_1.png"},
  @{url="https://images.unsplash.com/photo-1533134242443-d4fd215305ad?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_2.png"},
  @{url="https://images.unsplash.com/photo-1519869325930-281384150729?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_3.png"},
  @{url="https://images.unsplash.com/photo-1515037893149-de7f840978e2?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_4.png"},
  @{url="https://images.unsplash.com/photo-1571115177098-24deecaff314?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_5.png"},
  @{url="https://images.unsplash.com/photo-1549903072-7e6e0bedb7fb?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_6.png"},
  @{url="https://images.unsplash.com/photo-1588195538326-c5b1e9f80a1b?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_7.png"},
  @{url="https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_8.png"},
  @{url="https://images.unsplash.com/photo-1601379327628-220d9d06b001?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_9.png"},
  @{url="https://images.unsplash.com/photo-1553177595-4de2bb0842b9?auto=format&fit=crop&w=400&q=80"; file="$dir\prod_10.png"}
)

foreach ($job in $jobs) {
    Invoke-WebRequest -Uri $job.url -OutFile $job.file -UseBasicParsing
    Write-Host "Downloaded $($job.file)"
}
