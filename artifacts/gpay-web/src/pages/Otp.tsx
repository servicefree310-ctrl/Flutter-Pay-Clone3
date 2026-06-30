import React, { useState, useEffect, useRef } from 'react';
import { useLocation } from 'wouter';
import { motion } from 'framer-motion';
import { ChevronLeft } from 'lucide-react';
import { useApp } from '../store';

export function Otp() {
  const [otp, setOtp] = useState(['', '', '', '', '', '']);
  const [timer, setTimer] = useState(30);
  const [, setLocation] = useLocation();
  const { dispatch } = useApp();
  const inputRefs = useRef<(HTMLInputElement | null)[]>([]);

  useEffect(() => {
    const interval = setInterval(() => {
      setTimer((prev) => (prev > 0 ? prev - 1 : 0));
    }, 1000);
    return () => clearInterval(interval);
  }, []);

  const handleChange = (index: number, value: string) => {
    if (!/^\d*$/.test(value)) return;

    const newOtp = [...otp];
    newOtp[index] = value;
    setOtp(newOtp);

    // Auto advance
    if (value && index < 5) {
      inputRefs.current[index + 1]?.focus();
    }

    // Auto submit
    if (index === 5 && value && newOtp.every(d => d !== '')) {
      handleComplete();
    }
  };

  const handleKeyDown = (index: number, e: React.KeyboardEvent) => {
    if (e.key === 'Backspace' && !otp[index] && index > 0) {
      inputRefs.current[index - 1]?.focus();
    }
  };

  const handleComplete = () => {
    dispatch({ type: 'LOGIN', payload: { phone: '9876543210' } });
    setLocation('/home');
  };

  return (
    <div className="h-full flex flex-col bg-white">
      <div className="p-4 flex items-center">
        <button 
          onClick={() => setLocation('/')}
          className="p-2 rounded-full hover:bg-gray-100 transition-colors"
        >
          <ChevronLeft className="w-6 h-6 text-gray-700" />
        </button>
      </div>

      <div className="px-6 flex-1 flex flex-col mt-4">
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
        >
          <h1 className="text-2xl font-bold text-gray-900 mb-2">Verify phone</h1>
          <p className="text-gray-500 mb-8">
            We sent a code to <span className="font-semibold text-gray-900">+91 98765 43210</span>
          </p>

          <div className="flex justify-between gap-2 mb-8">
            {otp.map((digit, index) => (
              <input
                key={index}
                ref={(el) => (inputRefs.current[index] = el)}
                type="text"
                inputMode="numeric"
                maxLength={1}
                value={digit}
                onChange={(e) => handleChange(index, e.target.value)}
                onKeyDown={(e) => handleKeyDown(index, e)}
                className="w-12 h-14 text-center text-2xl font-semibold border-2 border-gray-200 rounded-xl focus:border-primary focus:ring-2 focus:ring-primary/20 outline-none transition-all bg-gray-50 focus:bg-white"
              />
            ))}
          </div>

          <p className="text-xs text-gray-400 text-center mb-6">Demo: Use any 6 digits</p>

          <div className="flex justify-center text-sm">
            {timer > 0 ? (
              <span className="text-gray-500">
                Resend code in <span className="font-medium text-gray-900">00:{timer.toString().padStart(2, '0')}</span>
              </span>
            ) : (
              <button className="text-primary font-semibold hover:text-blue-700">
                Resend SMS
              </button>
            )}
          </div>
        </motion.div>
      </div>

      <div className="p-6">
        <button
          onClick={handleComplete}
          disabled={otp.some(d => d === '')}
          className="w-full bg-primary hover:bg-blue-700 disabled:bg-gray-200 disabled:text-gray-400 text-white font-semibold py-4 rounded-xl transition-colors"
        >
          Verify
        </button>
      </div>
    </div>
  );
}
