<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FrmEagle Tech Pvt Ltd - Innovative Digital Solutions & Global Trade</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">
    <style>
        /* Reset and Base Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #333;
            overflow-x: hidden;
        }

        .container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        section {
            padding: 80px 0;
        }

        /* Buttons */
        .btn {
            display: inline-block;
            padding: 12px 30px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            cursor: pointer;
            border: 2px solid transparent;
        }

        .btn-primary {
            background-color: #3498db;
            color: white;
        }

        .btn-primary:hover {
            background-color: #2980b9;
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(52, 152, 219, 0.3);
        }

        .btn-outline {
            background-color: transparent;
            color: #3498db;
            border-color: #3498db;
        }

        .btn-outline:hover {
            background-color: #3498db;
            color: white;
        }

        .btn-light {
            background-color: white;
            color: #3498db;
        }

        .btn-light:hover {
            background-color: #f8f9fa;
        }

        .btn-outline-light {
            background-color: transparent;
            color: white;
            border-color: white;
        }

        .btn-outline-light:hover {
            background-color: white;
            color: #3498db;
        }

        /* Preloader */
        .preloader {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: white;
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        .loader {
            text-align: center;
        }

        .loader-logo {
            width: 120px;
            height: auto;
            margin-bottom: 20px;
        }

        .loader-bar {
            width: 200px;
            height: 4px;
            background: #e0e0e0;
            border-radius: 2px;
            overflow: hidden;
            position: relative;
        }

        .loader-bar::after {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            height: 100%;
            width: 50%;
            background: #3498db;
            animation: loading 1.5s infinite ease-in-out;
        }

        @keyframes loading {
            0% { left: -50%; }
            100% { left: 100%; }
        }

        /* Back to Top */
        .back-to-top {
            position: fixed;
            bottom: 30px;
            right: 30px;
            width: 50px;
            height: 50px;
            background: #3498db;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            z-index: 1000;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
        }

        .back-to-top.show {
            opacity: 1;
            visibility: visible;
        }

        /* Navigation */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            background: white;
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            z-index: 1000;
        }

        .navbar .container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
        }

        .logo {
            display: flex;
            align-items: center;
            text-decoration: none;
            color: #2c3e50;
            font-weight: 700;
            font-size: 1.5rem;
        }

        .logo img {
            height: 40px;
            margin-right: 10px;
        }

        .nav-links {
            display: flex;
            list-style: none;
        }

        .nav-links li {
            margin-left: 30px;
        }

        .nav-links a {
            text-decoration: none;
            color: #333;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .nav-links a:hover,
        .nav-links a.active {
            color: #3498db;
        }

        .hamburger {
            display: none;
            flex-direction: column;
            cursor: pointer;
        }

        .hamburger span {
            width: 25px;
            height: 3px;
            background: #333;
            margin: 3px 0;
            transition: 0.3s;
        }

        /* Hero Section */
        .hero {
            height: 100vh;
            position: relative;
            overflow: hidden;
        }

        .hero-slider {
            height: 100%;
            position: relative;
        }

        .slide {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-size: cover;
            background-position: center;
            opacity: 0;
            transition: opacity 1s ease;
        }

        .slide.active {
            opacity: 1;
        }

        .slide::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.6);
        }

        .hero-content {
            position: relative;
            z-index: 1;
            color: white;
            max-width: 800px;
            padding-top: 150px;
        }

        .hero-content h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
        }

        .hero-content p {
            font-size: 1.2rem;
            margin-bottom: 30px;
        }

        .hero-buttons {
            display: flex;
            gap: 20px;
        }

        .slider-controls {
            position: absolute;
            bottom: 50px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 20px;
            z-index: 2;
        }

        .slider-controls button {
            background: rgba(255,255,255,0.2);
            border: none;
            color: white;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .slider-controls button:hover {
            background: rgba(255,255,255,0.3);
        }

        .scroll-down {
            position: absolute;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 2;
        }

        .scroll-down a {
            color: white;
            font-size: 1.5rem;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
            40% {transform: translateY(-10px);}
            60% {transform: translateY(-5px);}
        }

        /* Section Header */
        .section-header {
            text-align: center;
            margin-bottom: 60px;
        }

        .section-subtitle {
            color: #3498db;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 0.9rem;
        }

        .section-title {
            font-size: 2.5rem;
            margin: 15px 0;
            color: #2c3e50;
        }

        .section-divider {
            width: 80px;
            height: 3px;
            background: #3498db;
            margin: 20px auto;
        }

        .section-description {
            color: #666;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        /* About Section */
        .about-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
            align-items: center;
        }

        .about-image {
            position: relative;
        }

        .image-wrapper img {
            width: 100%;
            border-radius: 10px;
        }

        .experience-badge {
            position: absolute;
            bottom: 20px;
            right: -20px;
            background: #3498db;
            color: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            min-width: 120px;
        }

        .years {
            font-size: 2rem;
            font-weight: 700;
            display: block;
        }

        .text {
            font-size: 0.9rem;
            display: block;
        }

        .about-text h3 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        .about-features {
            margin: 30px 0;
        }

        .feature-item {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }

        .feature-item i {
            color: #27ae60;
            margin-right: 10px;
        }

        .about-stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin: 40px 0;
            text-align: center;
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: #3498db;
        }

        .stat-label {
            color: #666;
            font-size: 0.9rem;
        }

        /* Services Section */
        .services-section {
            background: #f9f9f9;
        }

        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
        }

        .service-card {
            background: white;
            padding: 40px 30px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .service-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }

        .service-icon {
            position: relative;
            width: 80px;
            height: 80px;
            margin-bottom: 25px;
        }

        .service-icon i {
            font-size: 2.5rem;
            color: #3498db;
            position: relative;
            z-index: 2;
        }

        .icon-bg {
            position: absolute;
            top: -10px;
            left: -10px;
            width: 60px;
            height: 60px;
            background: rgba(52, 152, 219, 0.1);
            border-radius: 50%;
        }

        .service-card h3 {
            margin-bottom: 15px;
            color: #2c3e50;
        }

        .service-image {
            position: absolute;
            bottom: 0;
            right: 0;
            width: 100px;
            height: 100px;
            background-size: cover;
            background-position: center;
            opacity: 0.1;
            border-top-left-radius: 50%;
        }

        /* Import/Export Section */
        .import-export-section {
            background: white;
        }

        .trade-overview {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
            margin-bottom: 60px;
        }

        .trade-image img {
            width: 100%;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .trade-features {
            margin: 30px 0;
        }

        .trade-feature {
            display: flex;
            align-items: flex-start;
            margin-bottom: 25px;
        }

        .trade-feature i {
            font-size: 24px;
            color: #3498db;
            margin-right: 15px;
            margin-top: 5px;
        }

        .trade-feature h4 {
            margin-bottom: 5px;
            color: #333;
        }

        .trade-feature p {
            color: #666;
            font-size: 14px;
        }

        .trade-services {
            background: #f8f9fa;
            padding: 40px;
            border-radius: 15px;
            margin: 60px 0;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
        }

        .services-title {
            text-align: center;
            margin-bottom: 40px;
            color: #2c3e50;
            font-size: 2rem;
        }

        .trade-services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }

        .trade-service-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            transition: transform 0.3s ease;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .trade-service-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }

        .trade-service-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #3498db, #2c3e50);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
        }

        .trade-service-icon i {
            font-size: 24px;
            color: white;
        }

        .trade-service-card h4 {
            color: #2c3e50;
            margin-bottom: 20px;
            font-size: 1.3rem;
        }

        .trade-service-card ul {
            list-style: none;
            padding: 0;
        }

        .trade-service-card li {
            padding: 8px 0;
            color: #555;
            display: flex;
            align-items: center;
        }

        .trade-service-card li i {
            color: #27ae60;
            margin-right: 10px;
            font-size: 14px;
        }

        .product-categories {
            margin: 60px 0;
        }

        .product-categories h3 {
            text-align: center;
            margin-bottom: 40px;
            color: #2c3e50;
            font-size: 2rem;
        }

        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }

        .category-item {
            background: white;
            padding: 25px 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            border: 1px solid #eee;
        }

        .category-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            border-color: #3498db;
        }

        .category-item i {
            font-size: 32px;
            color: #3498db;
            margin-bottom: 15px;
            display: block;
        }

        .category-item span {
            font-weight: 600;
            color: #333;
            font-size: 1rem;
        }

        .trade-cta {
            background: linear-gradient(135deg, #2c3e50, #3498db);
            padding: 60px;
            border-radius: 15px;
            text-align: center;
            color: white;
            margin-top: 60px;
        }

        .trade-cta h3 {
            color: white;
            margin-bottom: 20px;
            font-size: 2rem;
        }

        .trade-cta p {
            color: rgba(255,255,255,0.9);
            font-size: 1.1rem;
            margin-bottom: 30px;
        }

        /* Portfolio Section */
        .portfolio-section {
            background: #f9f9f9;
        }

        .portfolio-filter {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 40px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 10px 25px;
            background: white;
            border: 2px solid #eee;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .filter-btn.active,
        .filter-btn:hover {
            background: #3498db;
            color: white;
            border-color: #3498db;
        }

        .portfolio-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }

        .portfolio-item {
            border-radius: 10px;
            overflow: hidden;
            position: relative;
        }

        .portfolio-image {
            height: 300px;
            overflow: hidden;
        }

        .portfolio-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .portfolio-item:hover img {
            transform: scale(1.1);
        }

        .portfolio-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(52, 152, 219, 0.9);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .portfolio-item:hover .portfolio-overlay {
            opacity: 1;
        }

        .overlay-content {
            text-align: center;
            color: white;
            padding: 20px;
        }

        .overlay-content h3 {
            margin-bottom: 10px;
            font-size: 1.5rem;
        }

        .portfolio-cta {
            text-align: center;
            margin-top: 60px;
        }

        .portfolio-cta p {
            font-size: 1.2rem;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        /* Testimonials */
        .testimonials-section {
            background: white;
        }

        .testimonials-slider {
            max-width: 800px;
            margin: 0 auto 40px;
            position: relative;
        }

        .testimonial-card {
            display: none;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .testimonial-card.active {
            display: block;
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .quote-icon {
            color: #3498db;
            font-size: 2rem;
            margin-bottom: 20px;
        }

        .testimonial-content p {
            font-size: 1.1rem;
            color: #555;
            margin-bottom: 30px;
            line-height: 1.8;
        }

        .testimonial-author {
            display: flex;
            align-items: center;
        }

        .author-image {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            overflow: hidden;
            margin-right: 20px;
        }

        .author-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .author-info h4 {
            margin-bottom: 5px;
            color: #2c3e50;
        }

        .author-info span {
            color: #666;
            font-size: 0.9rem;
            display: block;
            margin-bottom: 5px;
        }

        .rating {
            color: #f39c12;
        }

        .testimonial-controls {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 30px;
        }

        .testimonial-dots {
            display: flex;
            gap: 10px;
        }

        .dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #ddd;
            cursor: pointer;
        }

        .dot.active {
            background: #3498db;
        }

        .prev-testimonial,
        .next-testimonial {
            background: none;
            border: 2px solid #3498db;
            color: #3498db;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .prev-testimonial:hover,
        .next-testimonial:hover {
            background: #3498db;
            color: white;
        }

        /* Team Section */
        .team-section {
            background: #f9f9f9;
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
        }

        .team-member {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
        }

        .team-member:hover {
            transform: translateY(-10px);
        }

        .member-image {
            height: 250px;
            position: relative;
            overflow: hidden;
        }

        .member-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .member-social {
            position: absolute;
            bottom: -50px;
            left: 0;
            width: 100%;
            background: rgba(52, 152, 219, 0.9);
            display: flex;
            justify-content: center;
            gap: 15px;
            padding: 15px;
            transition: bottom 0.3s ease;
        }

        .team-member:hover .member-social {
            bottom: 0;
        }

        .member-social a {
            color: white;
            font-size: 1.2rem;
            transition: transform 0.3s ease;
        }

        .member-social a:hover {
            transform: scale(1.2);
        }

        .member-info {
            padding: 25px;
            text-align: center;
        }

        .member-info h3 {
            margin-bottom: 5px;
            color: #2c3e50;
        }

        .member-info span {
            color: #3498db;
            font-weight: 600;
            display: block;
            margin-bottom: 10px;
        }

        .member-info p {
            color: #666;
            font-size: 0.9rem;
        }

        /* CTA Section */
        .cta-section {
            background: linear-gradient(135deg, #3498db, #2c3e50);
            color: white;
            text-align: center;
            padding: 100px 0;
        }

        .cta-content h2 {
            font-size: 2.5rem;
            margin-bottom: 20px;
        }

        .cta-content p {
            font-size: 1.2rem;
            margin-bottom: 40px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            opacity: 0.9;
        }

        .cta-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        /* Contact Section */
        .contact-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
        }

        .info-item {
            display: flex;
            margin-bottom: 30px;
        }

        .info-icon {
            width: 60px;
            height: 60px;
            background: #3498db;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-right: 20px;
            flex-shrink: 0;
        }

        .info-text h3 {
            margin-bottom: 10px;
            color: #2c3e50;
        }

        .business-hours {
            margin: 30px 0;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
        }

        .business-hours h3 {
            margin-bottom: 15px;
            color: #2c3e50;
        }

        .business-hours p {
            margin-bottom: 10px;
            color: #555;
        }

        .contact-social h3 {
            margin-bottom: 15px;
            color: #2c3e50;
        }

        .social-links {
            display: flex;
            gap: 15px;
        }

        .social-links a {
            width: 40px;
            height: 40px;
            background: #3498db;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .social-links a:hover {
            background: #2980b9;
            transform: translateY(-3px);
        }

        .contact-form {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 15px;
            border: 2px solid #eee;
            border-radius: 5px;
            font-family: inherit;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #3498db;
        }

        .form-group textarea {
            height: 150px;
            resize: vertical;
        }

        /* Footer */
        .footer {
            background: #2c3e50;
            color: white;
            padding: 80px 0 20px;
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            margin-bottom: 50px;
        }

        .footer-about p {
            margin: 20px 0;
            color: #bdc3c7;
            line-height: 1.8;
        }

        .footer-logo {
            height: 50px;
            margin-bottom: 20px;
        }

        .footer-social {
            display: flex;
            gap: 15px;
        }

        .footer-social a {
            width: 40px;
            height: 40px;
            background: #34495e;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            transition: background 0.3s ease;
        }

        .footer-social a:hover {
            background: #3498db;
        }

        .footer-links h3,
        .footer-services h3,
        .footer-newsletter h3 {
            margin-bottom: 25px;
            color: white;
            font-size: 1.3rem;
        }

        .footer-links ul,
        .footer-services ul {
            list-style: none;
        }

        .footer-links li,
        .footer-services li {
            margin-bottom: 12px;
        }

        .footer-links a,
        .footer-services a {
            color: #bdc3c7;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-links a:hover,
        .footer-services a:hover {
            color: #3498db;
            padding-left: 5px;
        }

        .newsletter-form {
            display: flex;
            margin-top: 20px;
        }

        .newsletter-form input {
            flex: 1;
            padding: 15px;
            border: none;
            border-radius: 5px 0 0 5px;
        }

        .newsletter-form button {
            background: #3498db;
            color: white;
            border: none;
            padding: 15px 25px;
            border-radius: 0 5px 5px 0;
            cursor: pointer;
        }

        .footer-bottom {
            border-top: 1px solid #34495e;
            padding-top: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }

        .footer-legal {
            display: flex;
            gap: 20px;
        }

        .footer-legal a {
            color: #bdc3c7;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-legal a:hover {
            color: #3498db;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .hero-content h1 {
                font-size: 2.8rem;
            }

            .about-content,
            .trade-overview,
            .contact-content {
                grid-template-columns: 1fr;
                gap: 40px;
            }

            .trade-services-grid {
                grid-template-columns: 1fr;
            }

            .services-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .portfolio-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .hamburger {
                display: flex;
            }

            .nav-links {
                position: fixed;
                top: 80px;
                left: 0;
                width: 100%;
                background: white;
                flex-direction: column;
                align-items: center;
                padding: 20px 0;
                box-shadow: 0 10px 20px rgba(0,0,0,0.1);
                transform: translateY(-100%);
                opacity: 0;
                transition: all 0.3s ease;
            }

            .nav-links.active {
                transform: translateY(0);
                opacity: 1;
            }

            .nav-links li {
                margin: 15px 0;
            }

            .hero-content h1 {
                font-size: 2.2rem;
            }

            .hero-content p {
                font-size: 1rem;
            }

            .hero-buttons {
                flex-direction: column;
                gap: 15px;
            }

            .section-title {
                font-size: 2rem;
            }

            .services-grid {
                grid-template-columns: 1fr;
            }

            .portfolio-grid {
                grid-template-columns: 1fr;
            }

            .about-stats {
                grid-template-columns: repeat(2, 1fr);
            }

            .team-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .cta-buttons {
                flex-direction: column;
                align-items: center;
            }

            .cta-buttons .btn {
                width: 100%;
                max-width: 300px;
                text-align: center;
            }

            .footer-bottom {
                flex-direction: column;
                text-align: center;
                gap: 20px;
            }

            .trade-cta {
                padding: 40px 20px;
            }

            .trade-cta h3 {
                font-size: 1.5rem;
            }

            .categories-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 576px) {
            .section-title {
                font-size: 1.8rem;
            }

            .about-stats {
                grid-template-columns: 1fr;
            }

            .team-grid {
                grid-template-columns: 1fr;
            }

            .portfolio-grid {
                grid-template-columns: 1fr;
            }

            .categories-grid {
                grid-template-columns: 1fr;
            }

            .filter-btn {
                padding: 8px 15px;
                font-size: 0.9rem;
            }

            .testimonial-card {
                padding: 30px 20px;
            }

            .contact-form {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
    <!-- Preloader -->
    <div class="preloader">
        <div class="loader">
            <img src="logo.png.jpg" alt="FrmEagle Logo" class="loader-logo">
            <div class="loader-bar"></div>
        </div>
    </div>

    <!-- Back to Top Button -->
    <a href="#" class="back-to-top animate__animated animate__fadeInUp">
        <i class="fas fa-arrow-up"></i>
    </a>

    <!-- Navigation -->
    <nav class="navbar">
        <div class="container">
            <a href="#" class="logo">
                <img src="logo.png.jpg" alt="FrmEagle Tech Logo">
                <span>FrmEagle Tech</span>
            </a>
            <ul class="nav-links">
                <li><a href="#home" class="active">Home</a></li>
                <li><a href="#about">About</a></li>
                <li><a href="#services">Services</a></li>
                <li><a href="#import-export">Import/Export</a></li>
                <li><a href="#portfolio">Portfolio</a></li>
                <li><a href="#testimonials">Testimonials</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
            <div class="hamburger">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section id="home" class="hero">
        <div class="hero-slider">
            <div class="slide active" style="background-image: url('https://images.unsplash.com/photo-1499750310107-5fef28a66643?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80')">
                <div class="container">
                    <div class="hero-content animate__animated animate__fadeInUp">
                        <h1>Innovative Digital Solutions & Global Trade</h1>
                        <p>Transforming businesses with cutting-edge technology and international trade expertise</p>
                        <div class="hero-buttons">
                            <a href="#contact" class="btn btn-primary">Get Started</a>
                            <a href="#services" class="btn btn-outline">Our Services</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="slide" style="background-image: url('https://images.unsplash.com/photo-1551434678-e076c223a692?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80')">
                <div class="container">
                    <div class="hero-content">
                        <h1>Custom Software Development</h1>
                        <p>Tailored solutions for your unique business challenges</p>
                        <div class="hero-buttons">
                            <a href="#contact" class="btn btn-primary">Request Consultation</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="slide" style="background-image: url('https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80')">
                <div class="container">
                    <div class="hero-content">
                        <h1>Global Import & Export Solutions</h1>
                        <p>Connecting businesses worldwide with seamless trade services</p>
                        <div class="hero-buttons">
                            <a href="#import-export" class="btn btn-primary">Explore Trade Services</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="slider-controls">
            <button class="prev-slide"><i class="fas fa-chevron-left"></i></button>
            <button class="next-slide"><i class="fas fa-chevron-right"></i></button>
        </div>
        <div class="scroll-down">
            <a href="#about"><i class="fas fa-chevron-down"></i></a>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="about-section">
        <div class="container">
            <div class="section-header">
                <span class="section-subtitle">Who We Are</span>
                <h2 class="section-title">About FrmEagle Tech</h2>
                <div class="section-divider"></div>
                <p class="section-description">Driving digital transformation and global trade through innovation and expertise</p>
            </div>
            
            <div class="about-content">
                <div class="about-image">
                    <div class="image-wrapper">
                        <img src="https://images.unsplash.com/photo-1522071820081-009f0129c71c?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Our Team">
                        <div class="experience-badge">
                            <span class="years">8+</span>
                            <span class="text">Years Experience</span>
                        </div>
                    </div>
                </div>
                <div class="about-text">
                    <h3>We Deliver Results That Matter</h3>
                    <p>FrmEagle Tech Pvt Ltd is a diversified company offering innovative technology solutions and comprehensive import/export services. We specialize in delivering powerful digital solutions while connecting businesses globally through our trade expertise.</p>
                    
                    <div class="about-features">
                        <div class="feature-item">
                            <i class="fas fa-check-circle"></i>
                            <span>Technology & Trade Solutions</span>
                        </div>
                        <div class="feature-item">
                            <i class="fas fa-check-circle"></i>
                            <span>Global Network & Partnerships</span>
                        </div>
                        <div class="feature-item">
                            <i class="fas fa-check-circle"></i>
                            <span>Transparent Processes</span>
                        </div>
                        <div class="feature-item">
                            <i class="fas fa-check-circle"></i>
                            <span>Result-Oriented Approach</span>
                        </div>
                    </div>
                    
                    <div class="about-stats">
                        <div class="stat-item">
                            <div class="stat-number" data-count="150">150</div>
                            <div class="stat-label">Projects Completed</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number" data-count="95">95</div>
                            <div class="stat-label">Happy Clients</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number" data-count="40">40</div>
                            <div class="stat-label">Team Members</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number" data-count="25">25</div>
                            <div class="stat-label">Countries Served</div>
                        </div>
                    </div>
                    
                    <a href="#contact" class="btn btn-primary">Learn More About Us</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Services Section -->
    <section id="services" class="services-section">
        <div class="container">
            <div class="section-header">
                <span class="section-subtitle">What We Offer</span>
                <h2 class="section-title">Our Services</h2>
                <div class="section-divider"></div>
                <p class="section-description">Comprehensive digital solutions tailored to your business needs</p>
            </div>
            
            <div class="services-grid">
                <!-- Service 1 -->
                <div class="service-card">
                    <div class="service-icon">
                        <i class="fas fa-bullhorn"></i>
                        <div class="icon-bg"></div>
                    </div>
                    <h3>Digital Marketing</h3>
                    <p>Comprehensive digital strategies including SEO, PPC, social media, and content marketing to boost your online presence.</p>
                    <div class="service-image" style="background-image: url('https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80')"></div>
                </div>
                
                <!-- Service 2 -->
                <div class="service-card">
                    <div class="service-icon">
                        <i class="fas fa-code"></i>
                        <div class="icon-bg"></div>
                    </div>
                    <h3>Web Development</h3>
                    <p>Beautiful, responsive, and user-friendly websites that convert visitors to customers and drive business growth.</p>
                    <div class="service-image" style="background-image: url('https://images.unsplash.com/photo-1547658719-da2b51169166?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1964&q=80')"></div>
                </div>
                
                <!-- Service 3 -->
                <div class="service-card">
                    <div class="service-icon">
                        <i class="fas fa-mobile-alt"></i>
                        <div class="icon-bg"></div>
                    </div>
                    <h3>Mobile App Development</h3>
                    <p>iOS & Android apps tailored to your vision and business requirements with cutting-edge technology.</p>
                    <div class="service-image" style="background-image: url('https://images.unsplash.com/photo-1555774698-0b77e0d5fac6?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80')"></div>
                </div>
                
                <!-- Service 4 -->
                <div class="service-card">
                    <div class="service-icon">
                        <i class="fas fa-laptop-code"></i>
                        <div class="icon-bg"></div>
                    </div>
                    <h3>Custom Software</h3>
                    <p>Scalable software solutions tailored to your specific business operations and workflow requirements.</p>
                    <div class="service-image" style="background-image: url('https://images.unsplash.com/photo-1460925895917-afdab827c52f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2015&q=80')"></div>
                </div>
                
                <!-- Service 5 -->
                <div class="service-card">
                    <div class="service-icon">
                        <i class="fas fa-headset"></i>
                        <div class="icon-bg"></div>
                    </div>
                    <h3>Call Center Services</h3>
                    <p>Efficient and reliable support for all your customer interaction needs with 24/7 availability.</p>
                    <div class="service-image" style="background-image: url('https://images.unsplash.com/photo-1587825140708-dfaf72ae4b04?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80')"></div>
                </div>
                
                <!-- Service 6 -->
                <div class="service-card">
                    <div class="service-icon">
                        <i class="fas fa-chart-line"></i>
                        <div class="icon-bg"></div>
                    </div>
                    <h3>Business Analytics</h3>
                    <p>Data-driven insights and analytics to help you make informed business decisions and strategies.</p>
                    <div class="service-image" style="background-image: url('https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80')"></div>
                </div>
            </div>
        </div>
    </section>

    <!-- Import/Export Business Section -->
    <section id="import-export" class="import-export-section">
        <div class="container">
            <div class="section-header">
                <span class="section-subtitle">Global Trade Solutions</span>
                <h2 class="section-title">Import & Export Business</h2>
                <div class="section-divider"></div>
                <p class="section-description">Connecting markets worldwide with reliable trade solutions</p>
            </div>
            
            <div class="import-export-content">
                <div class="trade-overview">
                    <div class="trade-image">
                        <img src="https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Global Trade">
                    </div>
                    <div class="trade-text">
                        <h3>Your Global Trade Partner</h3>
                        <p>FrmEagle Tech extends its expertise to international trade, offering comprehensive import and export services. We facilitate seamless cross-border transactions with our extensive network and industry knowledge.</p>
                        
                        <div class="trade-features">
                            <div class="trade-feature">
                                <i class="fas fa-globe-asia"></i>
                                <div>
                                    <h4>Global Network</h4>
                                    <p>Connections with suppliers and buyers across 25+ countries</p>
                                </div>
                            </div>
                            <div class="trade-feature">
                                <i class="fas fa-file-contract"></i>
                                <div>
                                    <h4>Documentation & Compliance</h4>
                                    <p>Complete documentation and regulatory compliance handling</p>
                                </div>
                            </div>
                            <div class="trade-feature">
                                <i class="fas fa-shipping-fast"></i>
                                <div>
                                    <h4>Logistics Management</h4>
                                    <p>End-to-end logistics and supply chain solutions</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="trade-services">
                    <h3 class="services-title">Our Trade Services</h3>
                    <div class="trade-services-grid">
                        <div class="trade-service-card">
                            <div class="trade-service-icon">
                                <i class="fas fa-upload"></i>
                            </div>
                            <h4>Export Services</h4>
                            <ul>
                                <li><i class="fas fa-check"></i> Market Research & Analysis</li>
                                <li><i class="fas fa-check"></i> Product Sourcing</li>
                                <li><i class="fas fa-check"></i> Quality Inspection</li>
                                <li><i class="fas fa-check"></i> Export Documentation</li>
                                <li><i class="fas fa-check"></i> Shipping & Logistics</li>
                            </ul>
                        </div>
                        
                        <div class="trade-service-card">
                            <div class="trade-service-icon">
                                <i class="fas fa-download"></i>
                            </div>
                            <h4>Import Services</h4>
                            <ul>
                                <li><i class="fas fa-check"></i> Supplier Identification</li>
                                <li><i class="fas fa-check"></i> Price Negotiation</li>
                                <li><i class="fas fa-check"></i> Import Documentation</li>
                                <li><i class="fas fa-check"></i> Customs Clearance</li>
                                <li><i class="fas fa-check"></i> Last-mile Delivery</li>
                            </ul>
                        </div>
                        
                        <div class="trade-service-card">
                            <div class="trade-service-icon">
                                <i class="fas fa-handshake"></i>
                            </div>
                            <h4>Consulting Services</h4>
                            <ul>
                                <li><i class="fas fa-check"></i> Trade Advisory</li>
                                <li><i class="fas fa-check"></i> Regulatory Compliance</li>
                                <li><i class="fas fa-check"></i> Market Entry Strategy</li>
                                <li><i class="fas fa-check"></i> Risk Management</li>
                                <li><i class="fas fa-check"></i> Trade Finance Support</li>
                            </ul>
                        </div>
                    </div>
                </div>
                
                <div class="product-categories">
                    <h3>Product Categories We Handle</h3>
                    <div class="categories-grid">
                        <div class="category-item">
                            <i class="fas fa-industry"></i>
                            <span>Industrial Machinery</span>
                        </div>
                        <div class="category-item">
                            <i class="fas fa-car"></i>
                            <span>Automotive Parts</span>
                        </div>
                        <div class="category-item">
                            <i class="fas fa-laptop"></i>
                            <span>Electronics</span>
                        </div>
                        <div class="category-item">
                            <i class="fas fa-tshirt"></i>
                            <span>Textiles & Apparel</span>
                        </div>
                        <div class="category-item">
                            <i class="fas fa-capsules"></i>
                            <span>Pharmaceuticals</span>
                        </div>
                        <div class="category-item">
                            <i class="fas fa-seedling"></i>
                            <span>Agricultural Products</span>
                        </div>
                        <div class="category-item">
                            <i class="fas fa-box"></i>
                            <span>Packaging Materials</span>
                        </div>
                        <div class="category-item">
                            <i class="fas fa-home"></i>
                            <span>Construction Materials</span>
                        </div>
                    </div>
                </div>
                
                <div class="trade-cta">
                    <div class="cta-content">
                        <h3>Ready to Expand Your Business Globally?</h3>
                        <p>Contact our trade experts today for a free consultation on your import/export needs</p>
                        <a href="#contact" class="btn btn-primary">Get Trade Consultation</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Portfolio Section -->
    <section id="portfolio" class="portfolio-section">
        <div class="container">
            <div class="section-header">
                <span class="section-subtitle">Our Work</span>
                <h2 class="section-title">Portfolio</h2>
                <div class="section-divider"></div>
                <p class="section-description">Explore our successful projects and case studies</p>
            </div>
            
            <div class="portfolio-filter">
                <button class="filter-btn active" data-filter="all">All</button>
                <button class="filter-btn" data-filter="web">Web Design</button>
                <button class="filter-btn" data-filter="app">Mobile Apps</button>
                <button class="filter-btn" data-filter="software">Software</button>
                <button class="filter-btn" data-filter="marketing">Marketing</button>
                <button class="filter-btn" data-filter="trade">Trade Projects</button>
            </div>
            
            <div class="portfolio-grid">
                <!-- Portfolio Item 1 -->
                <div class="portfolio-item" data-category="web">
                    <div class="portfolio-image">
                        <img src="https://images.unsplash.com/photo-1542744173-8e7e53415bb0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="E-commerce Website">
                        <div class="portfolio-overlay">
                            <div class="overlay-content">
                                <h3>E-commerce Platform</h3>
                                <p>Complete online store solution</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Portfolio Item 2 -->
                <div class="portfolio-item" data-category="app">
                    <div class="portfolio-image">
                        <img src="https://images.unsplash.com/photo-1555774698-0b77e0d5fac6?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Fitness App">
                        <div class="portfolio-overlay">
                            <div class="overlay-content">
                                <h3>Fitness Tracker App</h3>
                                <p>iOS & Android health application</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Portfolio Item 3 -->
                <div class="portfolio-item" data-category="software">
                    <div class="portfolio-image">
                        <img src="https://images.unsplash.com/photo-1460925895917-afdab827c52f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2015&q=80" alt="CRM System">
                        <div class="portfolio-overlay">
                            <div class="overlay-content">
                                <h3>CRM System</h3>
                                <p>Custom customer relationship management</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Portfolio Item 4 -->
                <div class="portfolio-item" data-category="marketing">
                    <div class="portfolio-image">
                        <img src="https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Marketing Campaign">
                        <div class="portfolio-overlay">
                            <div class="overlay-content">
                                <h3>Digital Marketing Campaign</h3>
                                <p>Social media & PPC strategy</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Portfolio Item 5 -->
                <div class="portfolio-item" data-category="trade">
                    <div class="portfolio-image">
                        <img src="https://images.unsplash.com/photo-1441986300917-64674bd600d8?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Export Project">
                        <div class="portfolio-overlay">
                            <div class="overlay-content">
                                <h3>Textile Export Project</h3>
                                <p>International textile trade expansion</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Portfolio Item 6 -->
                <div class="portfolio-item" data-category="trade">
                    <div class="portfolio-image">
                        <img src="https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Import Project">
                        <div class="portfolio-overlay">
                            <div class="overlay-content">
                                <h3>Machinery Import Project</h3>
                                <p>Industrial equipment procurement</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="portfolio-cta">
                <p>Want to see more of our work?</p>
                <a href="#contact" class="btn btn-primary">Request Our Portfolio</a>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section id="testimonials" class="testimonials-section">
        <div class="container">
            <div class="section-header">
                <span class="section-subtitle">Client Feedback</span>
                <h2 class="section-title">Testimonials</h2>
                <div class="section-divider"></div>
                <p class="section-description">What our clients say about our services</p>
            </div>
            
            <div class="testimonials-slider">
                <!-- Testimonial 1 -->
                <div class="testimonial-card active">
                    <div class="testimonial-content">
                        <div class="quote-icon">
                            <i class="fas fa-quote-left"></i>
                        </div>
                        <p>FrmEagle Tech transformed our online presence completely. Their digital marketing strategy increased our leads by 150% in just three months. Highly recommended!</p>
                        <div class="testimonial-author">
                            <div class="author-image">
                                <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="John D.">
                            </div>
                            <div class="author-info">
                                <h4>John Davidson</h4>
                                <span>CEO, Retail Solutions</span>
                                <div class="rating">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Testimonial 2 -->
                <div class="testimonial-card">
                    <div class="testimonial-content">
                        <div class="quote-icon">
                            <i class="fas fa-quote-left"></i>
                        </div>
                        <p>The custom software developed by FrmEagle has streamlined our operations significantly. Their team understood our needs perfectly and delivered beyond expectations.</p>
                        <div class="testimonial-author">
                            <div class="author-image">
                                <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Sarah M.">
                            </div>
                            <div class="author-info">
                                <h4>Sarah Mitchell</h4>
                                <span>Operations Director, Logistics Co</span>
                                <div class="rating">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Testimonial 3 -->
                <div class="testimonial-card">
                    <div class="testimonial-content">
                        <div class="quote-icon">
                            <i class="fas fa-quote-left"></i>
                        </div>
                        <p>Their import/export services helped us expand to new markets seamlessly. The documentation and logistics support was exceptional. Truly reliable partners!</p>
                        <div class="testimonial-author">
                            <div class="author-image">
                                <img src="https://randomuser.me/api/portraits/men/67.jpg" alt="Robert K.">
                            </div>
                            <div class="author-info">
                                <h4>Robert Klein</h4>
                                <span>Founder, Manufacturing Co</span>
                                <div class="rating">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star-half-alt"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="testimonial-controls">
                <button class="prev-testimonial"><i class="fas fa-chevron-left"></i></button>
                <div class="testimonial-dots">
                    <span class="dot active"></span>
                    <span class="dot"></span>
                    <span class="dot"></span>
                </div>
                <button class="next-testimonial"><i class="fas fa-chevron-right"></i></button>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section class="team-section">
        <div class="container">
            <div class="section-header">
                <span class="section-subtitle">Our Experts</span>
                <h2 class="section-title">Meet The Team</h2>
                <div class="section-divider"></div>
                <p class="section-description">The talented professionals behind our success</p>
            </div>
            
            <div class="team-grid">
                <!-- Team Member 1 -->
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://randomuser.me/api/portraits/men/22.jpg" alt="Alex Johnson">
                        <div class="member-social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fab fa-github"></i></a>
                        </div>
                    </div>
                    <div class="member-info">
                        <h3>Alex Johnson</h3>
                        <span>CEO & Founder</span>
                        <p>Visionary leader with 15+ years in tech industry</p>
                    </div>
                </div>
                
                <!-- Team Member 2 -->
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://randomuser.me/api/portraits/women/33.jpg" alt="Priya Sharma">
                        <div class="member-social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fab fa-github"></i></a>
                        </div>
                    </div>
                    <div class="member-info">
                        <h3>Priya Sharma</h3>
                        <span>CTO</span>
                        <p>Technology strategist and innovation expert</p>
                    </div>
                </div>
                
                <!-- Team Member 3 -->
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://randomuser.me/api/portraits/men/45.jpg" alt="Michael Chen">
                        <div class="member-social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fab fa-github"></i></a>
                        </div>
                    </div>
                    <div class="member-info">
                        <h3>Michael Chen</h3>
                        <span>Lead Developer</span>
                        <p>Full-stack developer with 10+ years experience</p>
                    </div>
                </div>
                
                <!-- Team Member 4 -->
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://randomuser.me/api/portraits/women/28.jpg" alt="Emma Wilson">
                        <div class="member-social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fab fa-instagram"></i></a>
                        </div>
                    </div>
                    <div class="member-info">
                        <h3>Emma Wilson</h3>
                        <span>Marketing Director</span>
                        <p>Digital marketing and brand strategy specialist</p>
                    </div>
                </div>
                
                <!-- Team Member 5 -->
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://randomuser.me/api/portraits/men/50.jpg" alt="David Kumar">
                        <div class="member-social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fab fa-globe"></i></a>
                        </div>
                    </div>
                    <div class="member-info">
                        <h3>David Kumar</h3>
                        <span>Trade Director</span>
                        <p>Global trade and logistics specialist</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
        <div class="container">
            <div class="cta-content">
                <h2>Ready to Transform Your Business?</h2>
                <p>Contact us today to discuss how we can help you achieve your digital and global trade goals</p>
                <div class="cta-buttons">
                    <a href="#contact" class="btn btn-light">Get Free Consultation</a>
                    <a href="#import-export" class="btn btn-outline-light">
                        <i class="fas fa-globe"></i> Trade Services
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="contact-section">
        <div class="container">
            <div class="section-header">
                <span class="section-subtitle">Get In Touch</span>
                <h2 class="section-title">Contact Us</h2>
                <div class="section-divider"></div>
                <p class="section-description">We'd love to hear from you and discuss your project or trade requirements</p>
            </div>
            
            <div class="contact-content">
                <div class="contact-info">
                    <div class="info-item">
                        <div class="info-icon">
                            <i class="fas fa-map-marker-alt"></i>
                        </div>
                        <div class="info-text">
                            <h3>Our Location</h3>
                            <p>Behind Vidharbha Premium Housing Society<br>Near Gandhi Sagar Lake<br>Nagpur 440018</p>
                        </div>
                    </div>
                    
                    <div class="info-item">
                        <div class="info-icon">
                            <i class="fas fa-envelope"></i>
                        </div>
                        <div class="info-text">
                            <h3>Email Address</h3>
                            <p>Frmeagletech@gmail.com</p>
                        </div>
                    </div>
                    
                    <div class="info-item">
                        <div class="info-icon">
                            <i class="fas fa-phone"></i>
                        </div>
                        <div class="info-text">
                            <h3>Phone Number</h3>
                            <p>+91 1234567890</p>
                        </div>
                    </div>
                    
                    <div class="business-hours">
                        <h3>Business Hours</h3>
                        <p><strong>Tech Services:</strong> Mon-Sat: 9:00 AM - 6:00 PM</p>
                        <p><strong>Trade Department:</strong> Mon-Sat: 8:00 AM - 8:00 PM</p>
                    </div>
                    
                    <div class="contact-social">
                        <h3>Follow Us</h3>
                        <div class="social-links">
                            <a href="#"><i class="fab fa-facebook-f"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-instagram"></i></a>
                            <a href="#"><i class="fab fa-youtube"></i></a>
                        </div>
                    </div>
                </div>
                
                <form class="contact-form">
                    <div class="form-group">
                        <input type="text" placeholder="Your Name" required>
                    </div>
                    <div class="form-group">
                        <input type="email" placeholder="Your Email" required>
                    </div>
                    <div class="form-group">
                        <input type="text" placeholder="Subject">
                    </div>
                    <div class="form-group">
                        <select required>
                            <option value="">Select Service Type</option>
                            <option value="tech">Technology Services</option>
                            <option value="import">Import Services</option>
                            <option value="export">Export Services</option>
                            <option value="marketing">Digital Marketing</option>
                            <option value="other">Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <textarea placeholder="Your Message" required></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Send Message</button>
                </form>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-about">
                    <img src="logo.png.jpg" alt="FrmEagle Tech Logo" class="footer-logo">
                    <p>Innovative digital solutions and global trade services for your business growth and success. We deliver measurable results through cutting-edge technology and international trade expertise.</p>
                    <div class="footer-social">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
                
                <div class="footer-links">
                    <h3>Quick Links</h3>
                    <ul>
                        <li><a href="#home">Home</a></li>
                        <li><a href="#about">About Us</a></li>
                        <li><a href="#services">Services</a></li>
                        <li><a href="#import-export">Import/Export</a></li>
                        <li><a href="#portfolio">Portfolio</a></li>
                        <li><a href="#contact">Contact</a></li>
                    </ul>
                </div>
                
                <div class="footer-services">
                    <h3>Our Services</h3>
                    <ul>
                        <li><a href="#services">Digital Marketing</a></li>
                        <li><a href="#services">Web Development</a></li>
                        <li><a href="#services">Mobile App Development</a></li>
                        <li><a href="#services">Custom Software</a></li>
                        <li><a href="#import-export">Import Services</a></li>
                        <li><a href="#import-export">Export Services</a></li>
                    </ul>
                </div>
                
                <div class="footer-newsletter">
                    <h3>Newsletter</h3>
                    <p>Subscribe to our newsletter for the latest updates and offers.</p>
                    <form class="newsletter-form">
                        <input type="email" placeholder="Your Email" required>
                        <button type="submit"><i class="fas fa-paper-plane"></i></button>
                    </form>
                </div>
            </div>
            
            <div class="footer-bottom">
                <div class="copyright">
                    <p>&copy; <span id="current-year">2024</span> FrmEagle Tech Pvt Ltd. All rights reserved.</p>
                </div>
                <div class="footer-legal">
                    <a href="#">Privacy Policy</a>
                    <a href="#">Terms of Service</a>
                    <a href="#">Cookie Policy</a>
                    <a href="#">Trade Terms</a>
                </div>
            </div>
        </div>
    </footer>

    <!-- JavaScript -->
    <script>
        // Wait for the page to load
        document.addEventListener('DOMContentLoaded', function() {
            
            // Preloader
            window.addEventListener('load', function() {
                const preloader = document.querySelector('.preloader');
                preloader.style.display = 'none';
            });
            
            // Mobile Navigation Toggle
            const hamburger = document.querySelector('.hamburger');
            const navLinks = document.querySelector('.nav-links');
            
            hamburger.addEventListener('click', function() {
                navLinks.classList.toggle('active');
                hamburger.classList.toggle('active');
            });
            
            // Close mobile menu when clicking on a link
            document.querySelectorAll('.nav-links a').forEach(link => {
                link.addEventListener('click', () => {
                    navLinks.classList.remove('active');
                    hamburger.classList.remove('active');
                });
            });
            
            // Back to Top Button
            const backToTop = document.querySelector('.back-to-top');
            
            window.addEventListener('scroll', function() {
                if (window.pageYOffset > 300) {
                    backToTop.classList.add('show');
                } else {
                    backToTop.classList.remove('show');
                }
            });
            
            backToTop.addEventListener('click', function(e) {
                e.preventDefault();
                window.scrollTo({
                    top: 0,
                    behavior: 'smooth'
                });
            });
            
            // Hero Slider
            const slides = document.querySelectorAll('.slide');
            const prevBtn = document.querySelector('.prev-slide');
            const nextBtn = document.querySelector('.next-slide');
            let currentSlide = 0;
            
            function showSlide(index) {
                slides.forEach(slide => slide.classList.remove('active'));
                slides[index].classList.add('active');
                currentSlide = index;
            }
            
            function nextSlide() {
                let nextIndex = (currentSlide + 1) % slides.length;
                showSlide(nextIndex);
            }
            
            function prevSlide() {
                let prevIndex = (currentSlide - 1 + slides.length) % slides.length;
                showSlide(prevIndex);
            }
            
            if (prevBtn && nextBtn) {
                prevBtn.addEventListener('click', prevSlide);
                nextBtn.addEventListener('click', nextSlide);
            }
            
            // Auto slide every 5 seconds
            setInterval(nextSlide, 5000);
            
            // Testimonial Slider
            const testimonials = document.querySelectorAll('.testimonial-card');
            const prevTestimonial = document.querySelector('.prev-testimonial');
            const nextTestimonial = document.querySelector('.next-testimonial');
            const dots = document.querySelectorAll('.dot');
            let currentTestimonial = 0;
            
            function showTestimonial(index) {
                testimonials.forEach(testimonial => testimonial.classList.remove('active'));
                dots.forEach(dot => dot.classList.remove('active'));
                
                testimonials[index].classList.add('active');
                dots[index].classList.add('active');
                currentTestimonial = index;
            }
            
            if (prevTestimonial && nextTestimonial) {
                prevTestimonial.addEventListener('click', function() {
                    let prevIndex = (currentTestimonial - 1 + testimonials.length) % testimonials.length;
                    showTestimonial(prevIndex);
                });
                
                nextTestimonial.addEventListener('click', function() {
                    let nextIndex = (currentTestimonial + 1) % testimonials.length;
                    showTestimonial(nextIndex);
                });
            }
            
            // Dots click events
            dots.forEach((dot, index) => {
                dot.addEventListener('click', function() {
                    showTestimonial(index);
                });
            });
            
            // Portfolio Filter
            const filterBtns = document.querySelectorAll('.filter-btn');
            const portfolioItems = document.querySelectorAll('.portfolio-item');
            
            filterBtns.forEach(btn => {
                btn.addEventListener('click', function() {
                    // Remove active class from all buttons
                    filterBtns.forEach(b => b.classList.remove('active'));
                    // Add active class to clicked button
                    this.classList.add('active');
                    
                    const filterValue = this.getAttribute('data-filter');
                    
                    portfolioItems.forEach(item => {
                        if (filterValue === 'all' || item.getAttribute('data-category') === filterValue) {
                            item.style.display = 'block';
                        } else {
                            item.style.display = 'none';
                        }
                    });
                });
            });
            
            // Update current year in footer
            const currentYear = new Date().getFullYear();
            document.getElementById('current-year').textContent = currentYear;
            
            // Smooth scrolling for anchor links
            document.querySelectorAll('a[href^="#"]').forEach(anchor => {
                anchor.addEventListener('click', function(e) {
                    const href = this.getAttribute('href');
                    
                    if (href === '#') return;
                    
                    e.preventDefault();
                    const targetElement = document.querySelector(href);
                    
                    if (targetElement) {
                        window.scrollTo({
                            top: targetElement.offsetTop - 80,
                            behavior: 'smooth'
                        });
                    }
                });
            });
            
            // Animate elements on scroll
            function animateOnScroll() {
                const elements = document.querySelectorAll('.service-card, .about-image, .about-text, .trade-image, .trade-text');
                
                elements.forEach(element => {
                    const elementPosition = element.getBoundingClientRect().top;
                    const screenPosition = window.innerHeight / 1.3;
                    
                    if (elementPosition < screenPosition) {
                        element.style.opacity = '1';
                        element.style.transform = 'translateY(0)';
                    }
                });
            }
            
            // Set initial state for animated elements
            document.querySelectorAll('.service-card, .about-image, .about-text, .trade-image, .trade-text').forEach(el => {
                el.style.opacity = '0';
                el.style.transform = 'translateY(20px)';
                el.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
            });
            
            window.addEventListener('scroll', animateOnScroll);
            // Trigger once on load
            animateOnScroll();
            
            // Form submission
            const contactForm = document.querySelector('.contact-form');
            const newsletterForm = document.querySelector('.newsletter-form');
            
            if (contactForm) {
                contactForm.addEventListener('submit', function(e) {
                    e.preventDefault();
                    alert('Thank you for your message! We will get back to you soon.');
                    this.reset();
                });
            }
            
            if (newsletterForm) {
                newsletterForm.addEventListener('submit', function(e) {
                    e.preventDefault();
                    alert('Thank you for subscribing to our newsletter!');
                    this.reset();
                });
            }
        });
    </script>
</body>
</html>
