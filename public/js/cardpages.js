
      // Initialize AOS (Animate On Scroll)
document.addEventListener('DOMContentLoaded', function() {
    AOS.init({
        duration: 800,
        easing: 'ease-out',
        once: true,
        offset: 100
    });

    // Create animated chart
    createTrendChart();
    
    // Add interactive hover effects
    initializeInteractiveElements();
    
    // Add scroll animations
    initializeScrollAnimations();
});

// Function to create the trend chart
function createTrendChart() {
    const canvas = document.getElementById('trendChart');
    if (!canvas) return;
    
    const ctx = canvas.getContext('2d');
    const width = canvas.width;
    const height = canvas.height;
    
    // Chart data points
    const dataPoints = [10, 15, 12, 25, 20, 30, 35];
    const maxValue = Math.max(...dataPoints);
    
    // Clear canvas
    ctx.clearRect(0, 0, width, height);
    
    // Draw trend line
    ctx.beginPath();
    ctx.strokeStyle = '#4CAF50';
    ctx.lineWidth = 2;
    
    dataPoints.forEach((point, index) => {
        const x = (index / (dataPoints.length - 1)) * (width - 10) + 5;
        const y = height - (point / maxValue) * (height - 10) - 5;
        
        if (index === 0) {
            ctx.moveTo(x, y);
        } else {
            ctx.lineTo(x, y);
        }
    });
    
    ctx.stroke();
    
    // Draw data points
    dataPoints.forEach((point, index) => {
        const x = (index / (dataPoints.length - 1)) * (width - 10) + 5;
        const y = height - (point / maxValue) * (height - 10) - 5;
        
        ctx.beginPath();
        ctx.fillStyle = '#4CAF50';
        ctx.arc(x, y, 2, 0, 2 * Math.PI);
        ctx.fill();
    });
    
    // Animate the chart drawing
    animateChart(ctx, dataPoints, width, height, maxValue);
}

// Function to animate chart drawing
function animateChart(ctx, dataPoints, width, height, maxValue) {
    let progress = 0;
    const duration = 2000; // 2 seconds
    const startTime = Date.now();
    
    function animate() {
        const currentTime = Date.now();
        progress = Math.min((currentTime - startTime) / duration, 1);
        
        // Clear canvas
        ctx.clearRect(0, 0, width, height);
        
        // Draw animated line
        ctx.beginPath();
        ctx.strokeStyle = '#4CAF50';
        ctx.lineWidth = 2;
        
        const pointsToShow = Math.floor(progress * dataPoints.length);
        
        for (let i = 0; i <= pointsToShow; i++) {
            if (i >= dataPoints.length) break;
            
            const x = (i / (dataPoints.length - 1)) * (width - 10) + 5;
            const y = height - (dataPoints[i] / maxValue) * (height - 10) - 5;
            
            if (i === 0) {
                ctx.moveTo(x, y);
            } else {
                ctx.lineTo(x, y);
            }
        }
        
        ctx.stroke();
        
        // Draw points
        for (let i = 0; i <= pointsToShow; i++) {
            if (i >= dataPoints.length) break;
            
            const x = (i / (dataPoints.length - 1)) * (width - 10) + 5;
            const y = height - (dataPoints[i] / maxValue) * (height - 10) - 5;
            
            ctx.beginPath();
            ctx.fillStyle = '#4CAF50';
            ctx.arc(x, y, 2, 0, 2 * Math.PI);
            ctx.fill();
        }
        
        if (progress < 1) {
            requestAnimationFrame(animate);
        }
    }
    
    // Start animation after a delay
    setTimeout(() => {
        animate();
    }, 1000);
}

// Function to initialize interactive elements
function initializeInteractiveElements() {
    // Add hover effects to floating stats
    const floatingStats = document.querySelectorAll('.floating-stat');
    
    floatingStats.forEach(stat => {
        stat.addEventListener('mouseenter', function() {
            this.style.transform = 'scale(1.05)';
            this.style.transition = 'transform 0.3s ease';
        });
        
        stat.addEventListener('mouseleave', function() {
            this.style.transform = 'scale(1)';
        });
    });
    
    // Add hover effects to floating chart
    const floatingChart = document.querySelector('.floating-chart');
    if (floatingChart) {
        floatingChart.addEventListener('mouseenter', function() {
            this.style.transform = 'scale(1.05) rotate(2deg)';
            this.style.transition = 'transform 0.3s ease';
        });
        
        floatingChart.addEventListener('mouseleave', function() {
            this.style.transform = 'scale(1) rotate(0deg)';
        });
    }
    
    // Add click effects to feature items
    const featureItems = document.querySelectorAll('.feature-item');
    
    featureItems.forEach(item => {
        item.addEventListener('click', function() {
            // Add a pulse effect
            this.style.transform = 'scale(0.98)';
            setTimeout(() => {
                this.style.transform = 'scale(1)';
            }, 150);
        });
    });
}

// Function to initialize scroll animations
function initializeScrollAnimations() {
    // Animate numbers when they come into view
    const observerOptions = {
        threshold: 0.5,
        rootMargin: '0px 0px -50px 0px'
    };
    
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                animateNumbers(entry.target);
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);
    
    // Observe stat numbers
    const statNumbers = document.querySelectorAll('.stat-number');
    statNumbers.forEach(number => {
        observer.observe(number);
    });
}

// Function to animate numbers counting up
function animateNumbers(element) {
    const finalNumber = parseInt(element.textContent);
    const duration = 2000;
    const increment = finalNumber / (duration / 16);
    let currentNumber = 0;
    
    const timer = setInterval(() => {
        currentNumber += increment;
        if (currentNumber >= finalNumber) {
            currentNumber = finalNumber;
            clearInterval(timer);
        }
        element.textContent = Math.floor(currentNumber) + '%';
    }, 16);
}

// Add parallax effect to floating elements
window.addEventListener('scroll', function() {
    const scrolled = window.pageYOffset;
    const parallaxElements = document.querySelectorAll('.floating-stat, .floating-chart');
    
    parallaxElements.forEach((element, index) => {
        const speed = 0.5 + (index * 0.1);
        const yPos = -(scrolled * speed);
        element.style.transform = `translateY(${yPos}px)`;
    });
});

// Add resize handler for responsive chart
window.addEventListener('resize', function() {
    setTimeout(() => {
        createTrendChart();
    }, 100);
});

    document.addEventListener('DOMContentLoaded', function() {
        // Get all step links
        const stepLinks = document.querySelectorAll('.step-link');
        const stepItems = document.querySelectorAll('.step-item');
        const stepContents = document.querySelectorAll('.step-content');
        
        // Add click event to each link
        stepLinks.forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                
                // Remove active class from all links and items
                stepLinks.forEach(l => l.classList.remove('active'));
                stepItems.forEach(i => i.classList.remove('active'));
                
                // Add active class to clicked link and its parent
                this.classList.add('active');
                this.parentElement.classList.add('active');
                
                // Hide all step contents
                stepContents.forEach(content => {
                    content.style.display = 'none';
                });
                
                // Show the target step content
                const targetId = this.getAttribute('href').substring(1);
                document.getElementById(targetId).style.display = 'flex';
            });
        });
        
        // Set first step as active by default
        stepLinks[0].classList.add('active');
        stepItems[0].classList.add('active');
    });

      // Initialize AOS (Animate On Scroll)
document.addEventListener('DOMContentLoaded', function() {
    AOS.init({
        duration: 800,
        easing: 'ease-out',
        once: true,
        offset: 100
    });

    // Initialize benefits functionality
    initBenefits();
    
    // Add interactive elements
    addInteractiveElements();
    
    // Add image placeholders if needed
    generateImagePlaceholders();
});

// Function to initialize benefits functionality
function initBenefits() {
    const benefitItems = document.querySelectorAll('.benefit-item');
    const benefitDetails = document.querySelectorAll('.benefit-detail');
    const indicators = document.querySelectorAll('.indicator');
    
    if (!benefitItems.length) return;
    
    // Set initial active benefit
    let activeIndex = 0;
    
    // Add click event to benefit items
    benefitItems.forEach((item, index) => {
        item.addEventListener('click', () => {
            setActiveBenefit(index);
        });
    });
    
    // Add click event to indicators
    indicators.forEach((indicator, index) => {
        indicator.addEventListener('click', () => {
            setActiveBenefit(index);
        });
    });
    
    // Function to set active benefit
    function setActiveBenefit(index) {
        // Remove active class from all benefits, details, and indicators
        benefitItems.forEach(item => item.classList.remove('active'));
        benefitDetails.forEach(detail => detail.classList.remove('active'));
        indicators.forEach(ind => ind.classList.remove('active'));
        
        // Add active class to selected benefit, detail, and indicator
        benefitItems[index].classList.add('active');
        
        // Get the benefit number from data attribute
        const benefitNumber = benefitItems[index].getAttribute('data-benefit');
        
        // Find the corresponding detail and activate it
        const correspondingDetail = document.querySelector(`.benefit-detail[data-detail="${benefitNumber}"]`);
        if (correspondingDetail) {
            correspondingDetail.classList.add('active');
        }
        
        indicators[index].classList.add('active');
        
        // Scroll to the selected benefit (for mobile)
        if (window.innerWidth <= 768) {
            const itemWidth = benefitItems[index].offsetWidth;
            const containerPadding = parseInt(window.getComputedStyle(document.querySelector('.benefits-container')).paddingLeft);
            const scrollPosition = index * (itemWidth + 20) - containerPadding;
            
            document.querySelector('.benefits-container').scrollTo({
                left: scrollPosition,
                behavior: 'smooth'
            });
        }
        
        activeIndex = index;
        
        // Animate the detail image
        animateDetailImage(benefitNumber);
    }
    
    // Function to animate detail image
    function animateDetailImage(benefitNumber) {
        const detailImage = document.querySelector(`.benefit-detail[data-detail="${benefitNumber}"] .detail-image img`);
        if (!detailImage) return;
        
        detailImage.style.animation = 'none';
        setTimeout(() => {
            detailImage.style.animation = 'float 3s ease-in-out infinite';
        }, 10);
    }
    
    // Handle scroll events on benefits container
    let isScrolling;
    const benefitsContainer = document.querySelector('.benefits-container');
    if (benefitsContainer) {
        benefitsContainer.addEventListener('scroll', () => {
            clearTimeout(isScrolling);
            
            isScrolling = setTimeout(() => {
                // Find the benefit item closest to the center of the container
                const containerCenter = benefitsContainer.offsetWidth / 2;
                let closestIndex = 0;
                let minDistance = Infinity;
                
                benefitItems.forEach((item, index) => {
                    const rect = item.getBoundingClientRect();
                    const itemCenter = rect.left + rect.width / 2;
                    const containerRect = benefitsContainer.getBoundingClientRect();
                    const containerLeft = containerRect.left;
                    const distance = Math.abs((itemCenter - containerLeft) - containerCenter);
                    
                    if (distance < minDistance) {
                        minDistance = distance;
                        closestIndex = index;
                    }
                });
                
                // Update active benefit and indicator
                if (closestIndex !== activeIndex) {
                    setActiveBenefit(closestIndex);
                }
            }, 100);
        });
    }
    
    // Auto-scroll benefits on mobile
    let autoScrollInterval;
    
    function startAutoScroll() {
        if (window.innerWidth <= 768) {
            autoScrollInterval = setInterval(() => {
                let nextIndex = activeIndex + 1;
                if (nextIndex >= benefitItems.length) {
                    nextIndex = 0;
                }
                setActiveBenefit(nextIndex);
            }, 5000);
        }
    }
    
    function stopAutoScroll() {
        clearInterval(autoScrollInterval);
    }
    
    // Start auto-scroll on page load
    startAutoScroll();
    
    // Stop auto-scroll when user interacts with benefits
    benefitsContainer.addEventListener('mouseenter', stopAutoScroll);
    benefitsContainer.addEventListener('touchstart', stopAutoScroll);
    
    // Resume auto-scroll when user stops interacting
    benefitsContainer.addEventListener('mouseleave', startAutoScroll);
    benefitsContainer.addEventListener('touchend', () => {
        setTimeout(startAutoScroll, 3000);
    });
    
    // Handle window resize
    window.addEventListener('resize', () => {
        stopAutoScroll();
        startAutoScroll();
        
        // Adjust benefit details height for mobile
        adjustBenefitDetailsHeight();
    });
    
    // Initial adjustment for benefit details height
    adjustBenefitDetailsHeight();
    
    // Function to adjust benefit details section height
    function adjustBenefitDetailsHeight() {
        const detailsSection = document.querySelector('.benefit-details-section');
        if (!detailsSection) return;
        
        // Find the tallest detail
        let maxHeight = 0;
        benefitDetails.forEach(detail => {
            detail.style.position = 'static';
            detail.style.visibility = 'hidden';
            detail.style.opacity = '0';
            detail.style.height = 'auto';
            
            const height = detail.offsetHeight;
            if (height > maxHeight) {
                maxHeight = height;
            }
            
            detail.style.position = 'absolute';
            detail.style.visibility = '';
            detail.style.opacity = '';
        });
        
        // Set the height of the details section
        detailsSection.style.height = `${maxHeight}px`;
    }
    
    // Add keyboard navigation
    document.addEventListener('keydown', (e) => {
        if (e.key === 'ArrowLeft') {
            let prevIndex = activeIndex - 1;
            if (prevIndex < 0) {
                prevIndex = benefitItems.length - 1;
            }
            setActiveBenefit(prevIndex);
        } else if (e.key === 'ArrowRight') {
            let nextIndex = activeIndex + 1;
            if (nextIndex >= benefitItems.length) {
                nextIndex = 0;
            }
            setActiveBenefit(nextIndex);
        }
    });
}

// Function to add interactive elements
function addInteractiveElements() {
    // Add hover effect to CTA button
    const ctaButton = document.querySelector('.cta-button');
    if (ctaButton) {
        ctaButton.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-5px)';
        });
        
        ctaButton.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0)';
        });
    }
    
    // Add parallax effect to dashboard image
    const dashboardImage = document.querySelector('.dashboard-image');
    if (dashboardImage) {
        window.addEventListener('mousemove', function(e) {
            if (window.innerWidth <= 768) return;
            
            const mouseX = e.clientX / window.innerWidth - 0.5;
            const mouseY = e.clientY / window.innerHeight - 0.5;
            
            dashboardImage.style.transform = `perspective(1000px) rotateY(${mouseX * 5}deg) rotateX(${-mouseY * 5}deg) translateZ(10px)`;
        });
        
        document.addEventListener('mouseleave', function() {
            dashboardImage.style.transform = 'perspective(1000px) rotateY(0) rotateX(0) translateZ(0)';
        });
    }
    
    // Add hover effects to benefit details
    const detailImages = document.querySelectorAll('.detail-image img');
    detailImages.forEach(img => {
        img.addEventListener('mouseenter', function() {
            this.style.transform = 'scale(1.05)';
        });
        
        img.addEventListener('mouseleave', function() {
            this.style.transform = 'scale(1)';
        });
    });
    
    // Add scroll animations to benefit details
    const benefitDetails = document.querySelectorAll('.benefit-detail');
    benefitDetails.forEach(detail => {
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const listItems = detail.querySelectorAll('li');
                    listItems.forEach((item, index) => {
                        setTimeout(() => {
                            item.style.opacity = '0';
                            item.style.transform = 'translateX(-20px)';
                            item.style.transition = 'all 0.5s ease';
                            
                            setTimeout(() => {
                                item.style.opacity = '1';
                                item.style.transform = 'translateX(0)';
                            }, 50);
                        }, index * 200);
                    });
                    
                    observer.unobserve(detail);
                }
            });
        }, { threshold: 0.5 });
        
        observer.observe(detail);
    });
}

// Function to generate image placeholders
function generateImagePlaceholders() {
    // Generate benefit icons
    generateBenefitImages();
    
    // Generate detail images
    generateDetailImages();
    
    // Generate dashboard image if needed
    const dashboardImage = document.querySelector('.dashboard-image');
    if (dashboardImage && !dashboardImage.getAttribute('src')) {
        dashboardImage.src = generateDashboardImage();
    }
}

// Function to generate benefit images
function generateBenefitImages() {
    const benefitImages = document.querySelectorAll('.benefit-image img');
    
    benefitImages.forEach((img, index) => {
        if (!img.getAttribute('src') || img.getAttribute('src').includes('placeholder')) {
            const canvas = document.createElement('canvas');
            const ctx = canvas.getContext('2d');
            
            canvas.width = 160;
            canvas.height = 80;
            
            // Set background color based on index
            const colors = ['#f0f7ff', '#e6f7ff', '#e6fffa', '#f0fff4', '#f8f0ff'];
            ctx.fillStyle = colors[index % colors.length];
            ctx.fillRect(0, 0, canvas.width, canvas.height);
            
            // Draw icon
            ctx.fillStyle = '#0066ff';
            ctx.font = 'bold 24px Arial';
            
            const icons = ['📊', '📈', '📱', '💰', '📉'];
            const icon = icons[index % icons.length];
            ctx.fillText(icon, canvas.width / 2 - 12, canvas.height / 2 + 10);
            
            // Set as image source
            img.src = canvas.toDataURL();
        }
    });
}

// Function to generate detail images
function generateDetailImages() {
    const detailImages = document.querySelectorAll('.detail-image img');
    
    detailImages.forEach((img, index) => {
        if (!img.getAttribute('src') || img.getAttribute('src').includes('placeholder')) {
            const canvas = document.createElement('canvas');
            const ctx = canvas.getContext('2d');
            
            canvas.width = 400;
            canvas.height = 300;
            
            // Set background color based on index
            const colors = ['#f0f7ff', '#e6f7ff', '#e6fffa', '#f0fff4', '#f8f0ff'];
            ctx.fillStyle = colors[index % colors.length];
            ctx.fillRect(0, 0, canvas.width, canvas.height);
            
            // Draw border
            ctx.strokeStyle = '#0066ff';
            ctx.lineWidth = 3;
            ctx.strokeRect(10, 10, canvas.width - 20, canvas.height - 20);
            
            // Draw title
            ctx.fillStyle = '#333';
            ctx.font = 'bold 24px Arial';
            
            const titles = ['Targeted Market', 'Conversion Levels', 'Mobile Internet', 'ROI', 'Brand Visibility'];
            const title = titles[index % titles.length];
            ctx.fillText(title, canvas.width / 2 - ctx.measureText(title).width / 2, 50);
            
            // Draw illustration
            ctx.fillStyle = '#0066ff';
            
            // Different illustration for each benefit
            switch (index % 5) {
                case 0: // Targeted Market
                    drawTargetIcon(ctx, canvas.width / 2, canvas.height / 2);
                    break;
                case 1: // Conversion Levels
                    drawChartIcon(ctx, canvas.width / 2, canvas.height / 2);
                    break;
                case 2: // Mobile Internet
                    drawMobileIcon(ctx, canvas.width / 2, canvas.height / 2);
                    break;
                case 3: // ROI
                    drawMoneyIcon(ctx, canvas.width / 2, canvas.height / 2);
                    break;
                case 4: // Brand Visibility
                    drawBrandIcon(ctx, canvas.width / 2, canvas.height / 2);
                    break;
            }
            
            // Set as image source
            img.src = canvas.toDataURL();
        }
    });
}

// Function to generate dashboard image
function generateDashboardImage() {
    const canvas = document.createElement('canvas');
    const ctx = canvas.getContext('2d');
    
    canvas.width = 600;
    canvas.height = 400;
    
    // Draw background
    ctx.fillStyle = '#f0f7ff';
    ctx.fillRect(0, 0, canvas.width, canvas.height);
    
    // Draw header
    ctx.fillStyle = '#ffffff';
    ctx.fillRect(0, 0, canvas.width, 60);
    
    // Draw logo
    ctx.fillStyle = '#0066ff';
    ctx.font = 'bold 24px Arial';
    ctx.fillText('SEO CHANGE', 20, 40);
    
    // Draw navigation
    ctx.fillStyle = '#333333';
    ctx.font = '14px Arial';
    let navX = 200;
    ['Home', 'About', 'Features', 'Pricing', 'Contact'].forEach(item => {
        ctx.fillText(item, navX, 40);
        navX += 80;
    });
    
    // Draw main content area
    ctx.fillStyle = '#ffffff';
    ctx.fillRect(20, 80, 560, 150);
    
    // Draw heading
    ctx.fillStyle = '#333333';
    ctx.font = 'bold 18px Arial';
    ctx.fillText('Rank Your Site At Top From Others!', 40, 120);
    
    // Draw subtext
    ctx.fillStyle = '#666666';
    ctx.font = '14px Arial';
    ctx.fillText('Get to the top of search results with our proven SEO strategies', 40, 150);
    ctx.fillText('that drive more traffic and increase conversions.', 40, 170);
    
    // Draw button
    ctx.fillStyle = '#0066ff';
    ctx.fillRect(40, 190, 120, 30);
    ctx.fillStyle = '#ffffff';
    ctx.font = '14px Arial';
    ctx.fillText('Get Started', 70, 210);
    
    // Draw chart area
    ctx.fillStyle = '#ffffff';
    ctx.fillRect(300, 100, 250, 100);
    
    // Draw chart
    ctx.strokeStyle = '#00c853';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(320, 170);
    ctx.lineTo(350, 140);
    ctx.lineTo(380, 160);
    ctx.lineTo(410, 130);
    ctx.lineTo(440, 150);
    ctx.lineTo(470, 120);
    ctx.lineTo(500, 110);
    ctx.lineTo(530, 90);
    ctx.stroke();
    
    // Draw features section
    ctx.fillStyle = '#ffffff';
    ctx.fillRect(20, 250, 560, 130);
    
    // Draw feature boxes
    const featureWidth = 160;
    const featureGap = 30;
    let featureX = 40;
    
    for (let i = 0; i < 3; i++) {
        // Draw feature box
        ctx.fillStyle = '#f8f9fa';
        ctx.fillRect(featureX, 270, featureWidth, 90);
        
        // Draw feature icon
        ctx.fillStyle = '#0066ff';
        ctx.beginPath();
        ctx.arc(featureX + 30, 300, 15, 0, Math.PI * 2);
        ctx.fill();
        
        // Draw feature title
        ctx.fillStyle = '#333333';
        ctx.font = 'bold 14px Arial';
        ctx.fillText('Feature ' + (i + 1), featureX + 60, 290);
        
        // Draw feature description
        ctx.fillStyle = '#666666';
        ctx.font = '12px Arial';
        ctx.fillText('Short description of', featureX + 60, 310);
        ctx.fillText('this amazing feature', featureX + 60, 325);
        
        featureX += featureWidth + featureGap;
    }
    
    return canvas.toDataURL();
}

// Helper functions to draw icons
function drawTargetIcon(ctx, x, y) {
    const radius = 80;
    
    // Draw outer circle
    ctx.beginPath();
    ctx.arc(x, y, radius, 0, Math.PI * 2);
    ctx.strokeStyle = '#0066ff';
    ctx.lineWidth = 5;
    ctx.stroke();
    
    // Draw middle circle
    ctx.beginPath();
    ctx.arc(x, y, radius * 0.7, 0, Math.PI * 2);
    ctx.strokeStyle = '#0066ff';
    ctx.lineWidth = 4;
    ctx.stroke();
    
    // Draw inner circle
    ctx.beginPath();
    ctx.arc(x, y, radius * 0.4, 0, Math.PI * 2);
    ctx.strokeStyle = '#0066ff';
    ctx.lineWidth = 3;
    ctx.stroke();
    
    // Draw center
    ctx.beginPath();
    ctx.arc(x, y, radius * 0.1, 0, Math.PI * 2);
    ctx.fillStyle = '#0066ff';
    ctx.fill();
}

function drawChartIcon(ctx, x, y) {
    const width = 160;
    const height = 120;
    
    // Draw chart background
    ctx.fillStyle = '#ffffff';
    ctx.fillRect(x - width / 2, y - height / 2, width, height);
    ctx.strokeStyle = '#0066ff';
    ctx.lineWidth = 2;
    ctx.strokeRect(x - width / 2, y - height / 2, width, height);
    
    // Draw axes
    ctx.beginPath();
    ctx.moveTo(x - width / 2 + 20, y - height / 2 + 20);
    ctx.lineTo(x - width / 2 + 20, y + height / 2 - 20);
    ctx.lineTo(x + width / 2 - 20, y + height / 2 - 20);
    ctx.strokeStyle = '#333';
    ctx.lineWidth = 2;
    ctx.stroke();
    
    // Draw bars
    const barWidth = 20;
    const barGap = 15;
    let barX = x - width / 2 + 40;
    const barHeights = [30, 60, 40, 70, 50];
    
    barHeights.forEach(height => {
        ctx.fillStyle = '#0066ff';
        ctx.fillRect(barX, y + height / 2 - 20 - height, barWidth, height);
        barX += barWidth + barGap;
    });
}

function drawMobileIcon(ctx, x, y) {
    const width = 80;
    const height = 140;
    
    // Draw phone outline
    ctx.fillStyle = '#333';
    ctx.fillRect(x - width / 2, y - height / 2, width, height);
    
    // Draw screen
    ctx.fillStyle = '#ffffff';
    ctx.fillRect(x - width / 2 + 5, y - height / 2 + 15, width - 10, height - 30);
    
    // Draw home button
    ctx.beginPath();
    ctx.arc(x, y + height / 2 - 15, 10, 0, Math.PI * 2);
    ctx.fillStyle = '#ffffff';
    ctx.fill();
    
    // Draw app icons
    const iconSize = 15;
    const iconGap = 5;
    let iconX = x - width / 2 + 15;
    let iconY = y - height / 2 + 30;
    
    const colors = ['#0066ff', '#00c853', '#ff3d00', '#ffab00'];
    
    for (let i = 0; i < 8; i++) {
        ctx.fillStyle = colors[i % colors.length];
        ctx.fillRect(iconX, iconY, iconSize, iconSize);
        
        iconX += iconSize + iconGap;
        if ((i + 1) % 3 === 0) {
            iconX = x - width / 2 + 15;
            iconY += iconSize + iconGap;
        }
    }
}

function drawMoneyIcon(ctx, x, y) {
    const radius = 70;
    
    // Draw coin
    ctx.beginPath();
    ctx.arc(x, y, radius, 0, Math.PI * 2);
    ctx.fillStyle = '#ffab00';
    ctx.fill();
    ctx.strokeStyle = '#ff8f00';
    ctx.lineWidth = 3;
    ctx.stroke();
    
    // Draw dollar sign
    ctx.fillStyle = '#ffffff';
    ctx.font = 'bold 80px Arial';
    ctx.fillText('$', x - 20, y + 30);
}

function drawBrandIcon(ctx, x, y) {
    const size = 140;
    
    // Draw building
    ctx.fillStyle = '#0066ff';
    ctx.fillRect(x - size / 2, y - size / 4, size, size / 2);
    
    // Draw roof
    ctx.beginPath();
    ctx.moveTo(x - size / 2 - 10, y - size / 4);
    ctx.lineTo(x, y - size / 2 - 20);
    ctx.lineTo(x + size / 2 + 10, y - size / 4);
    ctx.closePath();
    ctx.fillStyle = '#004dcf';
    ctx.fill();
    
    // Draw windows
    const windowSize = 20;
    const windowGap = 15;
    let windowX = x - size / 2 + 20;
    
    for (let i = 0; i < 5; i++) {
        ctx.fillStyle = '#ffffff';
        ctx.fillRect(windowX, y - size / 4 + 15, windowSize, windowSize);
        ctx.fillRect(windowX, y - size / 4 + 15 + windowSize + 10, windowSize, windowSize);
        windowX += windowSize + windowGap;
    }
    
    // Draw door
    ctx.fillStyle = '#004dcf';
    ctx.fillRect(x - 15, y + size / 4 - 40, 30, 40);
}
   
       