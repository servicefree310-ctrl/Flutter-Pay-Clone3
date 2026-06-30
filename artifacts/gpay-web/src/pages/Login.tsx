import React, { useState } from 'react';
import { useLocation } from 'wouter';
import { motion } from 'framer-motion';
import { useApp } from '../store';

export function Login() {
  const [phone, setPhone] = useState('');
  const [, setLocation] = useLocation();

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (phone.length >= 10) {
      setLocation('/otp');
    }
  };

  return (
    <div className="h-full flex flex-col relative bg-white">
      {/* Header Area */}
      <div className="flex-1 bg-gradient-to-b from-blue-600 to-blue-800 flex flex-col items-center justify-center p-8 text-white">
        <motion.div 
          initial={{ scale: 0.8, opacity: 0 }}
          animate={{ scale: 1, opacity: 1 }}
          transition={{ duration: 0.5 }}
          className="flex items-center gap-3 mb-6"
        >
          <div className="w-12 h-12 bg-white rounded-full flex items-center justify-center">
            <svg viewBox="0 0 24 24" className="w-6 h-6 text-blue-600" fill="currentColor">
              <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-1 14.5v-9l6 4.5-6 4.5z"/>
            </svg>
          </div>
          <span className="text-3xl font-bold tracking-tight">GPay</span>
        </motion.div>
        <p className="text-blue-100 text-center font-medium">Fast, safe & simple</p>
      </div>

      {/* Bottom Sheet Area */}
      <motion.div 
        initial={{ y: "100%" }}
        animate={{ y: 0 }}
        transition={{ type: "spring", damping: 25, stiffness: 200 }}
        className="bg-white rounded-t-3xl shadow-[0_-10px_40px_rgba(0,0,0,0.1)] p-6 pb-12 relative z-10"
      >
        <h2 className="text-xl font-bold text-gray-900 mb-2">Welcome to GPay</h2>
        <p className="text-gray-500 text-sm mb-6">Enter your phone number to proceed</p>

        <form onSubmit={handleSubmit} className="space-y-6">
          <div className="relative flex items-center border-2 border-gray-200 rounded-xl focus-within:border-primary focus-within:ring-4 focus-within:ring-primary/10 transition-all overflow-hidden bg-gray-50">
            <div className="pl-4 pr-3 py-3 border-r border-gray-200 flex items-center gap-2 bg-white text-gray-700 font-medium select-none">
              <span className="text-lg">🇮🇳</span>
              <span>+91</span>
            </div>
            <input
              type="tel"
              value={phone}
              onChange={(e) => setPhone(e.target.value.replace(/\D/g, '').slice(0, 10))}
              placeholder="Phone number"
              className="flex-1 bg-transparent px-4 py-3 outline-none text-lg tracking-wide text-gray-900 placeholder:text-gray-400 font-medium"
              autoFocus
            />
          </div>

          <p className="text-xs text-gray-400 text-center">Demo: Use any 10 digits</p>

          <button
            type="submit"
            disabled={phone.length < 10}
            className="w-full bg-primary hover:bg-blue-700 disabled:bg-gray-200 disabled:text-gray-400 text-white font-semibold py-4 rounded-xl transition-colors active:scale-[0.98]"
          >
            Get OTP
          </button>
        </form>
      </motion.div>
    </div>
  );
}
