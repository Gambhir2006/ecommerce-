# FreshCart - E-Commerce Platform

A comprehensive e-commerce platform for groceries, food, and vegetables delivery, similar to Flipkart.

## Features

### Customer Features
- 🏠 Home page with banner slider, categories, featured products
- 🛍 Product listing with search, filters, and sorting
- 📦 Product details with reviews and add to cart
- 🛒 Shopping cart functionality
- 💳 Checkout with multiple payment options
- ✅ Order management and tracking
- 👤 User account with authentication (JWT + OTP)
- ❤️ Wishlist functionality

### Admin Panel
- 📊 Dashboard with analytics
- 📦 Product management (CRUD)
- 📋 Order management
- 👥 Customer management
- 🎟️ Coupon and offer management

### Categories
- 🥦 Vegetables
- 🍎 Fruits
- 🥛 Dairy
- 🍚 Rice & Flour
- 🌾 Pulses
- 🍪 Snacks
- 🧃 Beverages
- 🧂 Spices

## Technology Stack

- **Frontend**: Next.js 14, React, TypeScript, Tailwind CSS
- **Backend**: Node.js, Express.js (API routes)
- **Database**: MongoDB with Mongoose
- **Authentication**: JWT + OTP
- **State Management**: Zustand
- **UI Components**: Custom components with Tailwind CSS
- **Payment**: Razorpay integration ready

## Getting Started

### Prerequisites

- Node.js 18+ installed
- MongoDB running locally or MongoDB Atlas connection string
- npm or yarn package manager

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd Ecommerce
```

2. Install dependencies:
```bash
npm install
```

3. Set up environment variables:
```bash
cp .env.example .env.local
```

Edit `.env.local` with your configuration:
```env
MONGODB_URI=mongodb://localhost:27017/freshcart
JWT_SECRET=your_jwt_secret_key_here
NEXTAUTH_SECRET=your_nextauth_secret_here
NEXTAUTH_URL=http://localhost:3000
RAZORPAY_KEY_ID=your_razorpay_key_id
RAZORPAY_KEY_SECRET=your_razorpay_key_secret
```

4. Run the development server:
```bash
npm run dev
```

5. Open [http://localhost:3000](http://localhost:3000) in your browser

## Project Structure

```
src/
├── app/                    # Next.js app directory
│   ├── api/               # API routes
│   │   ├── auth/          # Authentication endpoints
│   │   ├── products/      # Product endpoints
│   │   ├── orders/        # Order endpoints
│   │   ├── admin/         # Admin endpoints
│   │   └── coupons/       # Coupon endpoints
│   ├── globals.css       # Global styles
│   ├── layout.tsx         # Root layout
│   └── page.tsx           # Home page
├── components/            # React components
│   ├── home/             # Home page components
│   ├── ui/               # UI components
│   └── providers.tsx     # Context providers
├── lib/                  # Utility functions
│   ├── mongodb.ts        # MongoDB connection
│   └── utils.ts          # Helper functions
├── models/               # Mongoose models
│   ├── User.ts
│   ├── Product.ts
│   ├── Order.ts
│   ├── Category.ts
│   └── Coupon.ts
├── store/                # State management
│   └── cart-store.ts    # Cart state with Zustand
├── types/                # TypeScript types
│   └── index.ts
└── hooks/                # Custom hooks
    └── use-toast.ts
```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login with email/password
- `POST /api/auth/otp` - Send OTP to phone
- `POST /api/auth/verify-otp` - Verify OTP and login

### Products
- `GET /api/products` - Get all products (with filters)
- `POST /api/products` - Create new product (admin)
- `GET /api/products/[id]` - Get single product
- `PUT /api/products/[id]` - Update product (admin)
- `DELETE /api/products/[id]` - Delete product (admin)

### Categories
- `GET /api/categories` - Get all categories
- `POST /api/categories` - Create category (admin)

### Orders
- `GET /api/orders` - Get user orders
- `POST /api/orders` - Create new order
- `GET /api/orders/[id]` - Get single order
- `PATCH /api/orders/[id]` - Update/cancel order

### Admin
- `GET /api/admin/dashboard` - Get dashboard analytics
- `GET /api/admin/orders` - Get all orders
- `PATCH /api/admin/orders/[id]` - Update order status

### Coupons
- `GET /api/coupons` - Get all coupons
- `GET /api/coupons?code=CODE` - Validate coupon

## Database Models

### User
- name, email, phone, password
- addresses array
- wishlist array
- role (customer/admin)

### Product
- name, description, price, discountPrice
- category, subcategory, brand
- images array, stock
- rating, reviews
- featured, bestSeller flags

### Order
- user reference
- items array (product, quantity, price)
- totalAmount, discountAmount, finalAmount
- shippingAddress
- paymentMethod, paymentStatus
- orderStatus (pending, confirmed, packed, dispatched, delivered, cancelled)

### Category
- name, icon, image
- subcategories array

### Coupon
- code, discountType (percentage/flat)
- discountValue, minOrderValue
- validFrom, validUntil
- usageLimit, usedCount

## Features Implementation Status

- ✅ Project structure setup
- ✅ Database models
- ✅ Authentication API (JWT + OTP)
- ✅ Product API endpoints
- ✅ Order API endpoints
- ✅ Admin dashboard API
- ✅ Home page UI
- ✅ Cart state management
- ✅ Product listing page
- ✅ Product details page
- ✅ Cart page
- ✅ Checkout page
- ✅ Order tracking page
- ✅ Admin dashboard UI
- ✅ Admin product management
- ✅ Admin order management
- ✅ Admin customer management
- ✅ Admin coupon management
- ✅ Wishlist functionality
- ✅ Dark mode support
- ⏳ Payment integration (Razorpay ready)

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License.
