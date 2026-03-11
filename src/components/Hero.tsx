import { Sparkles } from 'lucide-react';

export default function Hero() {
  return (
    <div className="relative bg-gradient-to-br from-rose-50 via-pink-50 to-purple-50 overflow-hidden">
      <div className="absolute inset-0 bg-white/40"></div>

      <div className="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-20 md:py-32">
        <div className="grid md:grid-cols-2 gap-12 items-center">
          <div className="space-y-6">
            <div className="inline-flex items-center gap-2 bg-white/80 backdrop-blur-sm px-4 py-2 rounded-full text-sm font-medium text-rose-600 shadow-sm">
              <Sparkles className="w-4 h-4" />
              New Collection 2024
            </div>

            <h1 className="text-5xl md:text-6xl lg:text-7xl font-bold leading-tight">
              <span className="bg-gradient-to-r from-rose-600 via-pink-600 to-purple-600 bg-clip-text text-transparent">
                Elevate
              </span>
              <br />
              <span className="text-gray-900">Your Beauty</span>
            </h1>

            <p className="text-lg text-gray-600 leading-relaxed max-w-lg">
              Discover luxury cosmetics crafted with premium ingredients.
              Experience the perfect blend of nature and science for radiant,
              confident beauty.
            </p>

            <div className="flex flex-col sm:flex-row gap-4">
              <button className="bg-gradient-to-r from-rose-500 to-pink-500 text-white px-8 py-4 rounded-full font-medium hover:shadow-lg hover:scale-105 transition-all duration-300">
                Shop Now
              </button>
              <button className="bg-white text-gray-900 px-8 py-4 rounded-full font-medium border-2 border-gray-200 hover:border-rose-500 hover:text-rose-500 transition-all duration-300">
                Explore Collections
              </button>
            </div>

            <div className="grid grid-cols-3 gap-6 pt-8">
              <div>
                <div className="text-3xl font-bold text-gray-900">100%</div>
                <div className="text-sm text-gray-600">Cruelty Free</div>
              </div>
              <div>
                <div className="text-3xl font-bold text-gray-900">5K+</div>
                <div className="text-sm text-gray-600">Happy Customers</div>
              </div>
              <div>
                <div className="text-3xl font-bold text-gray-900">4.9</div>
                <div className="text-sm text-gray-600">Average Rating</div>
              </div>
            </div>
          </div>

          <div className="relative">
            <div className="absolute inset-0 bg-gradient-to-br from-rose-300 to-pink-300 rounded-full blur-3xl opacity-30 animate-pulse"></div>
            <img
              src="https://images.pexels.com/photos/3762879/pexels-photo-3762879.jpeg?auto=compress&cs=tinysrgb&w=800"
              alt="Beauty Products"
              className="relative rounded-3xl shadow-2xl w-full h-[500px] object-cover"
            />

            <div className="absolute -bottom-6 -left-6 bg-white p-6 rounded-2xl shadow-xl">
              <div className="flex items-center gap-4">
                <div className="w-12 h-12 bg-gradient-to-br from-rose-500 to-pink-500 rounded-full flex items-center justify-center">
                  <Sparkles className="w-6 h-6 text-white" />
                </div>
                <div>
                  <div className="text-sm text-gray-600">Special Offer</div>
                  <div className="text-lg font-bold text-gray-900">20% Off First Order</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
