import React, { useEffect } from 'react';
import { useLocation, useParams } from 'wouter';
import { motion } from 'framer-motion';
import { Check, Share2, ReceiptText } from 'lucide-react';
import { useApp } from '../store';
import { formatCurrency, formatDate } from '../lib/utils';
import confetti from 'canvas-confetti';

export function PaymentSuccess() {
  const { id } = useParams();
  const { state } = useApp();
  const [, setLocation] = useLocation();

  const transaction = state.transactions.find(t => t.id === id);

  useEffect(() => {
    // Fire confetti on load
    const duration = 3 * 1000;
    const end = Date.now() + duration;

    const frame = () => {
      confetti({
        particleCount: 3,
        angle: 60,
        spread: 55,
        origin: { x: 0 },
        colors: ['#34A853', '#1A73E8', '#FBBC04', '#EA4335']
      });
      confetti({
        particleCount: 3,
        angle: 120,
        spread: 55,
        origin: { x: 1 },
        colors: ['#34A853', '#1A73E8', '#FBBC04', '#EA4335']
      });

      if (Date.now() < end) {
        requestAnimationFrame(frame);
      }
    };
    frame();
  }, []);

  if (!transaction) return null;

  return (
    <div className="h-full flex flex-col bg-green-50">
      <div className="flex-1 flex flex-col items-center justify-center p-6 relative">
        {/* Background glow */}
        <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-64 h-64 bg-green-400/20 rounded-full blur-3xl"></div>
        
        <motion.div
          initial={{ scale: 0, opacity: 0 }}
          animate={{ scale: 1, opacity: 1 }}
          transition={{ type: "spring", stiffness: 200, damping: 20 }}
          className="w-28 h-28 bg-green-500 rounded-full flex items-center justify-center shadow-[0_0_0_8px_rgba(52,168,83,0.2)] mb-8 relative z-10"
        >
          <motion.div
            initial={{ pathLength: 0 }}
            animate={{ pathLength: 1 }}
            transition={{ duration: 0.5, delay: 0.2 }}
          >
            <Check className="w-14 h-14 text-white" strokeWidth={3} />
          </motion.div>
        </motion.div>

        <motion.div
          initial={{ y: 20, opacity: 0 }}
          animate={{ y: 0, opacity: 1 }}
          transition={{ delay: 0.3 }}
          className="text-center relative z-10 w-full"
        >
          <h2 className="text-3xl font-bold text-gray-900 mb-1">
            {formatCurrency(transaction.amount)}
          </h2>
          <p className="text-green-700 font-medium mb-6 flex items-center justify-center gap-1">
            <Check className="w-4 h-4" /> Paid successfully
          </p>

          <div className="bg-white rounded-2xl p-6 shadow-sm border border-gray-100 max-w-sm mx-auto">
            <div className="flex items-center gap-4 border-b border-gray-100 pb-4 mb-4">
              <div className="w-12 h-12 bg-blue-100 text-blue-600 rounded-full flex items-center justify-center text-xl font-bold shrink-0">
                {transaction.title.charAt(0)}
              </div>
              <div className="text-left flex-1 min-w-0">
                <p className="font-bold text-gray-900 truncate">To {transaction.title}</p>
                <p className="text-sm text-gray-500 truncate">{transaction.receiverUpiId}</p>
              </div>
            </div>
            
            <div className="space-y-3 text-sm text-left">
              <div className="flex justify-between">
                <span className="text-gray-500">Date</span>
                <span className="font-medium text-gray-900">{formatDate(transaction.dateTime)}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-500">UPI Ref ID</span>
                <span className="font-medium text-gray-900">{transaction.upiTransactionId}</span>
              </div>
            </div>
          </div>
        </motion.div>
      </div>

      <motion.div 
        initial={{ y: 100, opacity: 0 }}
        animate={{ y: 0, opacity: 1 }}
        transition={{ delay: 0.5 }}
        className="p-6 bg-white rounded-t-3xl shadow-[0_-10px_40px_rgba(0,0,0,0.05)] grid grid-cols-2 gap-4"
      >
        <button className="flex items-center justify-center gap-2 py-3.5 border-2 border-gray-200 text-gray-700 font-semibold rounded-xl hover:bg-gray-50 transition-colors">
          <Share2 className="w-5 h-5" /> Share
        </button>
        <button 
          onClick={() => setLocation('/home')}
          className="flex items-center justify-center gap-2 py-3.5 bg-primary text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
        >
          Done
        </button>
      </motion.div>
    </div>
  );
}
